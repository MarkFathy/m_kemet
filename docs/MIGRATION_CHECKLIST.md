# BLoC Migration Checklist

Status of the Cubit → BLoC migration. `presentation/cubit/` no longer exists;
every bloc lives in `presentation/bloc/` (core: `core/app_cubit/`,
`core/network/`).

| Feature | Bloc | Lives in | Awaitable facade | Status |
|---|---|---|---|---|
| Candidate Search (Freezed pilot) | `CandidateSearchBloc` | `features/candidate_search/presentation/bloc/` | — | Done |
| Onboarding | `OnboardingBloc` | `features/onboarding/presentation/bloc/` | — | Done |
| User Type | `UserTypeBloc` | `features/user_type_selection/presentation/bloc/` | — | Done |
| Bookmarks | `BookmarksBloc` | `features/bookmarks/presentation/bloc/` | — | Done |
| Company Requests | `CompanyRequestsBloc` | `features/company/presentation/bloc/` | — | Done |
| Notifications | `NotificationsBloc` | `features/notifications/presentation/bloc/` | — | Done |
| Candidate Detail | `CandidateDetailBloc` | `features/company/presentation/bloc/` | — | Done |
| Job Seeker Profile | `JobSeekerProfileBloc` | `features/job_seeker/presentation/bloc/` | `refreshProfile`, uploads, `submitProfile` | Done |
| Auth | `AuthBloc` | `features/auth/presentation/bloc/` | `logout()`, `deleteAccount() → bool` | Done |
| App (locale) | `AppBloc` | `core/app_cubit/` | `loadSettings/changeLanguage/toggleLanguage` | Done |
| Connectivity | `ConnectivityBloc` | `core/network/` | `retry()` | Done |

## Field-level conventions applied

- All states and domain entities use Freezed. `AuthState` message-reset
  semantics are explicit at call sites (`errorMessage: null` /
  `successMessage: null`).
- `isClosed` guards became `emit.isDone` guards after every `await`.
- Events are `sealed`; no event equality is defined.

## Known deviations / debt

- Dartz `Either` kept instead of fpdart (60 files already depend on it).
- `lib/src/...` layout kept (changing it touches every import for no runtime
  benefit).
- HTTP cancellation: `CancelToken` is supported at data source → repository →
  use case for candidate search, notifications list and profile fetch; blocs
  cancel superseded requests and cancel on dispose. Uploads are not
  auto-cancelled (partial-write risk). Cancellation maps to
  `CancelledException` and never emits a failure state. See
  `ARCHITECTURE_OPTIMIZATION_REPORT.md` → Networking hardening.
- Freezed is adopted for every state and domain entity; errors and `Failure`
  are plain Dart classes.
