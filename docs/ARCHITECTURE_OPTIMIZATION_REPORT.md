# Architecture & Performance Optimization Report

Date: 2026-12-09
Scope: project-wide BLoC migration, networking hardening, selective rebuilding,
tests, standards docs. Performance was the top priority; every claim below is
limited to what was actually implemented and measured.

## Final structure

- Feature-first Clean Architecture under `lib/src/features/<f>/{data,domain,presentation}`.
- All presentation controllers are `Bloc<Event, State>` with `sealed` events under
  `presentation/bloc/`. `presentation/cubit/` no longer exists.
- Dartz `Either<Failure, T>` contracts unchanged (documented deviation from fpdart).
- GetIt registrations updated; singleton vs factory kinds preserved.

## Migrated features (11)

| Bloc | Events file | Notes |
|---|---|---|
| `CandidateSearchBloc` | Freezed sealed union | Freezed pilot; request-generation staleness guard; 400 ms debounce; droppable load-more |
| `OnboardingBloc` | `onboarding_event.dart` | — |
| `UserTypeBloc` | `user_type_event.dart` | — |
| `BookmarksBloc` | `bookmarks_event.dart` | optimistic toggle + rollback preserved; session reset event |
| `CompanyRequestsBloc` | `company_requests_event.dart` | session reset event |
| `NotificationsBloc` | `notifications_event.dart` | `_statusLoaded` guard removes repeated status fetches on rebuild |
| `CandidateDetailBloc` | `candidate_detail_event.dart` | facades keep names used by the screen |
| `JobSeekerProfileBloc` | `job_seeker_profile_event.dart` | ~20 actions; awaitable uploads/refresh/submit via `Completer` |
| `AuthBloc` | `auth_event.dart` | `AuthState` untouched; awaitable `logout()`, `deleteAccount() → bool` |
| `AppBloc` (core) | `app_event.dart` | locale events; `loadSettings()` kept at app root |
| `ConnectivityBloc` (core) | `connectivity_event.dart` | connectivity stream moved into handler + `close()`; awaitable `retry()` |

### Awaitable-command pattern

Events that call sites await carry an optional `Completer`; the handler completes
it in `finally`. This replaced the Cubit methods' direct futures without
`stream.firstWhere` (which deadlocks on no-op events). `droppable()` was
deliberately **not** applied to uploads/submit because dropping an awaited event
would leave its completer unresolved.

## Networking hardening

- `ApiEndpoints.baseUrl` is the single backend origin (duplicate literal and the
  interceptor fallback removed).
- `PrettyDioLogger(requestHeader: false)` — Authorization header is no longer
  printed in debug logs.
- One interceptor-free bare `Dio` is created once and reused for token
  refresh/retry instead of allocating a client per request.
- Auth retry is tagged via `extra['_auth_retried']`; a retried request that is
  rejected again is not retried, preventing refresh loops.
- **Request cancellation** is wired end-to-end for the long-lived flows —
  candidate search, notifications list, and job-seeker profile fetch:
  - `CancelledException extends ServerException` (status 0, empty message).
  - `safeApiCall` maps `DioExceptionType.cancel` to
    `Left(ServerFailure(CancelledException()))`; `ErrorInterceptor` passes
    cancellation through untouched.
  - Optional `CancelToken` parameters added at data source → repository → use
    case layers (candidate search fetch/search/filter with 404 fallbacks,
    `getNotifications`, `getCandidateProfile`).
  - Blocs own their tokens: candidate search cancels the in-flight fetch when a
    new query/filter/fetch supersedes it (and load-more on refetch), notifications
    cancels on a new list request/session reset, job-seeker cancels on refresh;
    all cancel in `close()`. A cancelled result never emits a failure state.
  - Uploads are intentionally **not** auto-cancelled: aborting a multipart
    upload mid-flight risks partial writes on the server; upload cancellation
    would need an explicit user-facing "cancel" action.

## Selective rebuilding (Phase 4)

Converted to `BlocSelector` (or added `buildWhen` where several fields are used):

- `lib/app.dart` → `AppBloc` locale (whole `MaterialApp` no longer rebuilds on
  every app-state emission).
- `candidate_active_filters_bar.dart` → `activeFilter`.
- `candidate_search_bar.dart` → active filter count (badge only).
- `notification_bell_button.dart` → `unreadCount`.
- `candidate_detail_action_bar.dart` → record of `(isSent, isSending, statusLabel)`.
- `settings_tab.dart` and `job_seeker_settings_tab.dart` → `notificationsEnabled`.
- `language_switcher_button.dart` → `isArabic`.
- `candidate_search_tab.dart` → `buildWhen` on status/error/candidates/isLoadingMore.

Whole-state builders were kept where most of the state is consumed
(requests/saved/profile screens).

## Closed-bloc / stream-callback hardening

A device log showed an unhandled exception surfacing through the async tail
(`_DelayedData.perform` → `_startMicrotaskLoop`) with the exception header
truncated. `bloc` 9.2.3 delivers both state and event events through non-sync
broadcast controllers, so:

- any exception thrown by a state-stream callback (widget listener, selector)
  or by an event handler that emits **after** `close()` is rethrown and arrives
  as an unhandled error through exactly that stack tail;
- `stream.firstWhere(...)` used as a completion future completes with
  `StateError: No element` when the bloc closes before a terminal state, and a
  discarded future from a fire-and-forget facade becomes unhandled.

Hardening applied:

- `NotificationsBloc.loadNotifications`, `CandidateSearchBloc.fetch` and
  `CompanyRequestsBloc.fetch` are now `Completer`-based awaitable facades
  (the documented awaitable-command pattern) instead of
  `bloc.stream.firstWhere`; every handler completes the completer in `finally`,
  and the facades return a completed future when the bloc is already closed.
  Call sites: notifications screen/FCM foreground listener, candidate-search
  tab pull-to-refresh, requests-tab pull-to-refresh.
- Public facades that only `add()` now no-op when `isClosed`
  (`AuthBloc` all facades, `JobSeekerProfileBloc._awaitCompletion`), so
  fire-and-forget callers (FCM foreground handler, the 4 s status poll,
  `didChangeAppLifecycleState`) cannot throw on a closed bloc.
- Handlers in every bloc the app closes (`CandidateSearchBloc`,
  `AuthBloc`, `JobSeekerProfileBloc`, `CandidateDetailBloc`,
  `CompanyRequestsBloc`, `BookmarksBloc`, `NotificationsBloc`,
  `OnboardingBloc`, `UserTypeBloc`) guard with `isClosed` before the first
  `emit`; `emit.isDone` alone is insufficient for a queued event whose handler
  starts after `close()` (it is attached to a fresh emitter).
- `ConnectivityBloc` streams platform connectivity changes through
  `await emit.forEach(...)` inside its handler instead of retaining `emit` in
  a manual `listen` callback. Events delivered after the handler's future
  returned otherwise trip bloc's `!_isCompleted` assertion in debug builds
  (and silently emit outside the handler lifecycle in release).
- Regression test: `candidate_search_bloc_test.dart` → "fetch facade completes
  without throwing when the bloc closes".

## Tests (Phase 6)

- `test/features/candidate_search/candidate_search_bloc_test.dart` — fetch
  success, fetch failure, cancelled fetch never surfaces a failure state, local
  bookmark toggle without refetch, Freezed `copyWith` equality (5 tests, uses
  `bloc_test` + `mocktail`).
- `test/features/auth/auth_bloc_test.dart` — `deleteAccount` failure/success
  (awaitable bool), `fetchGenders` success, register-without-token login
  fallback (4 tests).
- `test/core/api_call_helper_test.dart` — typed-exception preservation plus
  cancellation → `CancelledException` mapping.
- `test/core/bloc_selector_rebuild_test.dart` — widget test proving a
  `BlocSelector` child does not rebuild when only an unselected state field
  changes (and does rebuild when the selected slice changes).
- `test/features/company/candidate_detail_cubit_test.dart` — updated for the
  Bloc facade (awaits terminal state instead of the void method).
- Full suite: **40 tests passing**.

## Verification results

| Command | Result |
|---|---|
| `dart format lib test` | 328 files, 211 reformatted (repo was not previously formatted at this line length) |
| `dart run build_runner build --delete-conflicting-outputs` | success |
| `flutter analyze` | **0 errors** at time of write; a later out-of-session edit to `analysis_options.yaml` enabled stricter lints, so the current tree reports pre-existing warnings/infos in untouched files (none in the blocs/widgets changed here) |
| `flutter test` | **40 passed** |
| `flutter build apk --debug` | success — `build/app/outputs/flutter-apk/app-debug.apk` (debug, multi-ABI; size varies by packaging) |

## Performance notes (honest)

No DevTools rebuild-count capture was performed in this environment, so no
numeric before/after rebuild figures are claimed. The implemented wins are
structural and verifiable from code:

1. `MaterialApp` rebuilds are now limited to locale changes.
2. Search badge/bell counters/filter chips rebuild independently of result lists.
3. The notifications status endpoint is fetched once per session instead of on
   every settings-tab rebuild (previous build-time cascade).
4. Token refresh no longer allocates a `Dio` per refresh/retry attempt.
5. Superseded search responses are discarded (generation guard) so stale results
   cannot overwrite fresher ones.
6. Superseded network requests are aborted with `CancelToken` instead of being
   left to complete in the background (search/filter refetch, notifications
   reload, profile refresh, bloc dispose).

## Remaining debt

1. **Phase 5 widget extraction** is partial. Done:
   - `candidate_card.dart` (250 → 73 lines) split into
     `candidate_card_header.dart` and `candidate_card_info_chips.dart`.
   - `professional_data_section.dart` (814 → 293) split into
     `professional_selection_sheets.dart` (picker bottom sheets).
   - `documents_upload_section.dart` (651 → 210) split into
     `document_upload_cards.dart` and `document_picker_actions.dart`.
   - `video_preview_modal.dart` (618 → 335) split into
     `video_player_area.dart` (player viewport + controls).
   - `candidate_filter_bottom_sheet.dart` (365 → 269) split into
     `candidate_filter_chips.dart` (country/profession chip groups).
   - `notifications_screen.dart` (365 → 309) split into
     `notification_filter_chip.dart`.
   Still oversized: `job_seeker_profile_setup_screen.dart` (474),
   `register_screen.dart` (413), `default_text_field.dart` (352),
   `intro_video_upload_card.dart` (364).
2. **Settings toggle extraction**: the plan's `StatefulWidget` extraction for the
   notifications toggle was not done; the rebuild-time bug is instead fixed by
   the idempotent `loadNotificationStatus` guard.
3. **Freezed** is used for every state and domain entity; `AuthState` message
   resets are explicit at call sites.
4. `dart format` produced a large mechanical diff; review by file group if you
   prefer to separate it from behavioral changes.
