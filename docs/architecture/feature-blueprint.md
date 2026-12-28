# Feature Architecture Blueprint (`job_seeker` Reference)

This document captures the completed `lib/features/job_seeker/` refactor as the project blueprint for all other features. Every path, type, count, and rule below reflects the code currently on disk.

Automated audit script: `tool/audit_job_seeker.ps1` (run with `-ReportOnly` to inspect violations without exiting non-zero).

---

## 1. The 12 Core Standards

| # | Standard | How `job_seeker` implements it |
|---|---|---|
| 1 | `view/` → `page` naming | Legacy `presentation/view/*_screen.dart` files were deleted and replaced by `*_page.dart` inside each sub-feature folder (`lib/features/job_seeker/presentation/main/job_seeker_main_page.dart`, `company_detail/company_detail_page.dart`, `contact_requests/my_contact_requests_page.dart`, `request_status/request_status_page.dart`, `profile/job_seeker_profile_setup_page.dart`). Routes in `lib/core/navigation/route_generator.dart` point directly to these pages. |
| 2 | Stateless where possible; scoped rebuilds | Widgets and tabs default to `StatelessWidget` (`CompaniesHeader`, `CompaniesSliverList`, `JobSeekerProfileTab`, `JobSeekerSettingsTab`, `JobSeekerRequestStatusTile`, `JobSeekerHeroCard`, `ProfessionalDataSection`). `BlocSelector` drives single-slice reads and `BlocBuilder` always defines `buildWhen:`. |
| 3 | Split large files into small widgets | Large setup/tab views are split into focused widget files under `widgets/` (for example, `profile/widgets/` contains 16 small widgets such as `cv_upload_card.dart`, `document_upload_card.dart`, `document_status_badge.dart`, `salary_currency_field.dart`, `selection_picker_field.dart`, `searchable_single_select_sheet.dart`, and `target_countries_sheet.dart`). |
| 4 | Flutter layered architecture | Strict `data/` → `domain/` ← `presentation/` separation with `fpdart` `Either`, DI in `lib/core/di/job_seeker_di.dart`, and pure Dart entities/usecases. |
| 5 | Theme via `context` (no hardcoded colors/fonts) | Semantic colors and text styles come from `context.colors`, `context.statusColors`, and `context.textTheme` (`lib/core/extensions/context_extension.dart`), spacing/radii from `AppPadding`/`AppMargin`/`AppSize`/`AppCircular`. Zero `AppColors.`, `Colors.`, `Color(0x`, `fontFamily:`, raw `TextStyle(`, or `fontSize:` in `lib/features/job_seeker/presentation/`. |
| 6 | Responsive via `MediaQuery.sizeOf` | Uses `MediaQuery.sizeOf(context).width` with `Responsive.isTabletOrWider(...)` and `Responsive.contentHorizontalPadding(...)` (`lib/features/job_seeker/presentation/main/job_seeker_main_page.dart`, `companies/widgets/companies_sliver_list.dart`). Zero `MediaQuery.of(` in `job_seeker`. |
| 7 | Plain `Scaffold` (not `AppScaffold`) | Pages use Flutter's `Scaffold` directly with `SafeArea` and `Responsive.contentHorizontalPadding` (e.g. `job_seeker_main_page.dart` uses `Scaffold(extendBody: true, ...)`). Zero `AppScaffold` references in `job_seeker`. (`AppScaffold` remains in `lib/core/widgets/` for unmigrated features.) |
| 8 | Freezed for models, entities, events, states | Every model, entity (except plain enums and `RequestCancellation`), BLoC event, and BLoC state uses `@freezed` with generated `.freezed.dart` living beside its source file. |
| 9 | `fpdart` `Either` everywhere | Repository and usecase contracts return `Future<Either<JobSeekerFailure, T>>`. `JobSeekerRepositoryImpl.getLookups()` combines parallel calls with `Either.Do(...)`. BLoCs handle outcomes via `result.fold(...)`. |
| 10 | All strings from l10n | User-facing strings come from `S.of(context)` (`lib/generated/l10n.dart`) with EN/AR parity in `lib/l10n/intl_en.arb` and `lib/l10n/intl_ar.arb`. Zero `S.current` in `data/` or BLoCs; zero hardcoded UI strings in `presentation/`. |
| 11 | Presentation-only UI (no logic in widgets) | Media picking/scanning lives in `CandidateMediaServiceImpl` (`data/services/candidate_media_service.dart`), dispatched through `presentation/profile/candidate_media_actions.dart`. Widgets contain zero `sl<`, `SessionManager`, `ImagePicker`, `VideoPlayerController`, `FilePicker`, `DocumentScanner`, or `.existsSync()`. |
| 12 | Minimal widget-tree depth | Unnecessary wrappers were removed (e.g., `CompaniesSliverList` returns a plain `SliverList` directly inside `CustomScrollView` when loaded, and `JobSeekerProfileTab` avoids redundant wrapper layers). No `shrinkWrap: true` in `presentation/`. |

---

## 2. Folder Structure Template

### Rules
- Group `presentation/` by sub-feature; keep `bloc/`, and `widgets/` subfolders only when they reduce clutter.
- Group `data/models/`, `domain/entities/`, and `domain/usecases/` by the same sub-feature names.
- **No loose files** directly inside `data/models/`, `domain/entities/`, or `domain/usecases/`.
- **No single-file folders** unless the group is genuinely its own sub-feature (e.g. `domain/usecases/contact_requests/`, `domain/usecases/lookups/`, `domain/usecases/shared/`).
- **No barrel files** (`index.dart` / re-export files). Import exact files using `package:m_kemet/...`.
- Keep `.freezed.dart` / `.g.dart` next to their source file so `part` / `part of` directives remain filename-relative.
- Cross-feature entities/models (like `ProfessionEntity` and `CountryEntity`) stay in `lib/shared/`.
- Mirror the sub-feature layout in `test/features/<feature>/`; keep cross-group tests and shared fixtures at the feature test root or layer root.

### Worked Example (`lib/features/job_seeker/`)

```text
lib/features/job_seeker/
├── data/
│   ├── datasources/                 (2 files — flat to avoid a single-file subfolder)
│   │   ├── candidate_upload_form_data.dart
│   │   └── job_seeker_remote_data_source.dart
│   ├── models/
│   │   ├── companies/               company_listing_model, paginated_companies_model (+ .freezed.dart)
│   │   ├── contact_requests/        contact_request_model (+ .freezed.dart)
│   │   ├── lookups/                 experience_level_model, qualification_model (+ .freezed.dart)
│   │   └── profile/                 candidate_profile_detail_model, candidate_document_model,
│   │                                candidate_profile_update_request_model (+ .freezed.dart)
│   ├── repositories/
│   │   └── job_seeker_repository_impl.dart
│   └── services/
│       └── candidate_media_service.dart (+ .freezed.dart)
├── domain/
│   ├── entities/
│   │   ├── companies/               company_listing_entity, paginated_companies_entity (+ .freezed.dart)
│   │   ├── contact_requests/        contact_request_entity (+ .freezed.dart), request_approval_status
│   │   ├── lookups/                 job_seeker_lookups_entity, experience_level_entity,
│   │   │                            qualification_entity (+ .freezed.dart)
│   │   ├── profile/                 candidate_profile_detail_entity, candidate_document_entity,
│   │   │                            update_candidate_profile_params (+ .freezed.dart)
│   │   └── shared/                  job_seeker_failure (+ .freezed.dart), request_cancellation
│   ├── repositories/
│   │   └── job_seeker_repository.dart
│   └── usecases/
│       ├── companies/               get_companies, get_company_detail, apply_to_company (+ .freezed.dart)
│       ├── contact_requests/        get_my_contact_requests_usecase
│       ├── lookups/                 get_job_seeker_lookups_usecase
│       ├── profile/                 get_candidate_profile (+ .freezed.dart), update_candidate_profile,
│       │                            upload_candidate_document (+ .freezed.dart),
│       │                            upload_candidate_video (+ .freezed.dart)
│       └── shared/                  job_seeker_usecase
└── presentation/
    ├── companies/
    │   ├── bloc/                    companies_bloc, companies_event, companies_state (+ .freezed.dart)
    │   ├── widgets/                 companies_header, companies_sliver_list, company_card, scroll_to_top_button
    │   └── job_seeker_companies_tab.dart
    ├── company_detail/
    │   ├── bloc/                    company_detail_bloc, _event, _state (+ .freezed.dart)
    │   ├── widgets/                 company_detail_action_bar, _header_card, _info_card, _location_card
    │   └── company_detail_page.dart
    ├── contact_requests/
    │   ├── bloc/                    my_contact_requests_bloc, _event, _state (+ .freezed.dart)
    │   ├── contact_request_card.dart
    │   └── my_contact_requests_page.dart
    ├── main/
    │   ├── bloc/                    job_seeker_main_bloc, _event, _state (+ .freezed.dart)
    │   └── job_seeker_main_page.dart
    ├── profile/
    │   ├── bloc/                    job_seeker_profile_bloc, _event, _state (+ .freezed.dart)
    │   ├── widgets/                 16 profile & profile-setup widgets
    │   ├── candidate_media_actions.dart
    │   ├── job_seeker_profile_setup_page.dart
    │   └── job_seeker_profile_tab.dart
    ├── request_status/
    │   ├── bloc/                    request_status_bloc, _event, _state (+ .freezed.dart)
    │   ├── widgets/                 application_timeline_step, approved/pending/rejected_status_card,
    │   │                            job_seeker_request_status_tile
    │   └── request_status_page.dart
    ├── settings/                    job_seeker_settings_tab, job_seeker_language_tile,
    │                                job_seeker_notification_toggle_tile
    └── shared/                      company_display_mapper, contact_request_display_mapper,
                                     job_seeker_l10n_mapper, profile_display_mapper
```

---

## 3. Layer Rules

### Domain Purity
- `domain/` must never import `data/`, `shared/data/`, `package:dio`, `dart:io`, `material_ui`, `CacheStorage`, or `S.current` (enforced by Check #5 in `tool/audit_job_seeker.ps1`).
- No UI formatting strings inside entities — formatting helpers live in presentation mappers (`presentation/shared/company_display_mapper.dart`, `contact_request_display_mapper.dart`, `profile_display_mapper.dart`).
- `JobSeekerLookupsEntity` holds domain entities only (`ProfessionEntity`, `CountryEntity` from `lib/shared/domain/entities/`, plus `ExperienceLevelEntity` and `QualificationEntity`).

### Typed Freezed Failures & Localization
- Failures are defined as a `@freezed sealed class` in `lib/features/job_seeker/domain/entities/shared/job_seeker_failure.dart`:
  `network`, `cancelled`, `notFound`, `conflict(backendMessage)`, `fileTooLarge(maxMb)`, `videoTooLarge(maxMb)`, `fileReadFailed`, `invalidResponse`, `uploadFailed`, `videoUploadFailed`, `server(statusCode, backendMessage)`.
- Presentation maps failures, `MediaPickError`, and `ProfileFeedback` to localized strings via `S.of(context)` in `lib/features/job_seeker/presentation/shared/job_seeker_l10n_mapper.dart`.
- When `backendMessage` is non-empty on `conflict` or `server`, it is preserved instead of being overwritten by generic copy.

### Repository Contract & Exception Mapping
- `JobSeekerRepositoryImpl` (`lib/features/job_seeker/data/repositories/job_seeker_repository_impl.dart`) maps models to entities and catches all exceptions exclusively in the repository.
- Dio exception mapping (`_mapServerException` + `DioExceptionType` checks):
  - `connectionTimeout`, `receiveTimeout`, `sendTimeout`, `connectionError`, `NetworkException` → `JobSeekerFailure.network()`
  - `CancelledException` → `JobSeekerFailure.cancelled()` (BLoCs emit no error state for cancellations)
  - `NotFoundException` / HTTP 404 → `JobSeekerFailure.notFound()`
  - `ConflictException` / HTTP 409 → `JobSeekerFailure.conflict(backendMessage: e.message)`
  - `FormatException` → `formatFailure` (typically `JobSeekerFailure.invalidResponse()`)
  - Other `ServerException` → `JobSeekerFailure.server(statusCode: e.statusCode, backendMessage: ...)`

### Upload Progress, Size Limits & Cancellation Contract
- Pure-Dart `RequestCancellation` (`domain/entities/shared/request_cancellation.dart`) decouples domain/BLoCs from `package:dio`. `JobSeekerRepositoryImpl._withCancelToken` bridges it to a Dio `CancelToken`.
- Normalized progress callback (`typedef UploadProgressCallback = void Function(double progress)` for `0.0..1.0`) lives in `domain/usecases/shared/job_seeker_usecase.dart`.
- Upload size guards run in the repository (`_maxImageUploadMb = 25`, `_maxVideoUploadMb = 100`) returning `fileTooLarge(maxMb)` / `videoTooLarge(maxMb)`. Temp files created during compression are deleted in `_deleteTempFile` when they differ from the original file.
- `JobSeekerProfileBloc` tracks a monotonic `_uploadGenerations` counter and `RequestCancellation` per `CandidateDocumentSlot` so a cancelled upload's failure/cleanup cannot overwrite a re-upload or a post-reset state.

### Explicit `FormData`
- Multipart payloads and MIME mappings live in `lib/features/job_seeker/data/datasources/candidate_upload_form_data.dart` (`CandidateUploadFormData.forDocument` and `CandidateUploadFormData.forIntroVideo`), keeping multipart field names (`document_type`, `file`, `video`, `duration_seconds`) explicit and unit-testable.

### Lookup Caching with Language & Generation Guards
- `JobSeekerRepositoryImpl.getLookups()` captures `requestLang = currentLanguage()` and `requestGen = _lookupCacheGeneration` **before** awaiting the 4 lookup calls (`getProfessions`, `getExperienceLevels`, `getQualifications`, `getCountries`).
- Calls run concurrently via `.wait` and combine with `Either.Do(...)` — fail-fast with zero partial caching.
- `invalidateLookupsCache()` increments `_lookupCacheGeneration` and clears `_cachedLookups` / `_cachedLanguage`, so a mid-fetch locale switch cannot poison the cache under the wrong language.

---

## 4. BLoC Rules

### Ownership Table (`lib/core/di/job_seeker_di.dart`)

| BLoC | DI Scope | Provided By | Closed By | Shared With |
|---|---|---|---|---|
| `JobSeekerMainBloc` | `registerFactoryParam<..., int, void>` | `JobSeekerMainPage` (`BlocProvider(create:)`) | Route dispose | `JobSeekerMainPage` only |
| `CompaniesBloc` | `registerFactory` | `JobSeekerMainPage` (`BlocProvider(create:)`) | Route dispose | Companies tab |
| `CompanyDetailBloc` | `registerFactoryParam<..., int, CompanyListingEntity?>` | `CompanyDetailPage` (`BlocProvider(create:)`) | Route dispose | `CompanyDetailPage` only |
| `MyContactRequestsBloc` | `registerFactory` | `MyContactRequestsPage` (`BlocProvider(create:)`) | Route dispose | `MyContactRequestsPage` only |
| `RequestStatusBloc` | `registerFactoryParam<..., RequestApprovalStatus, void>` | `RequestStatusPage` (`BlocProvider(create:)`) | Route dispose | `RequestStatusPage` only |
| `JobSeekerProfileBloc` | `registerLazySingleton` | `JobSeekerMainPage` & `JobSeekerProfileSetupPage` (`BlocProvider.value`) | DI `dispose` callback | Main tabs + Setup page |

### Singleton Session Reset
- `job_seeker_di.dart` keeps a nullable `_activeJobSeekerProfileBloc` reference and exposes `resetJobSeekerProfileSessionIfActive()`.
- `SessionManager.clearSession()` calls it **without** calling `sl<JobSeekerProfileBloc>()`, so logging out from a company session or before opening job-seeker screens never lazily instantiates the BLoC.
- `JobSeekerProfileBloc._sessionGeneration` increments on every `ProfileSessionReset` so in-flight requests from the previous account cannot emit into the next session.

### Event Transformers (`bloc_concurrency`)
Current usage in `lib/features/job_seeker/presentation/`:
- `droppable()`:
  - `CompaniesBloc` → `CompaniesLoadMoreRequested` (prevents duplicate pagination requests during fast scroll)
  - `JobSeekerProfileBloc` → `ProfileConnectivityRestored` (prevents duplicate retry bursts on flaky reconnect)
- `concurrent()`:
  - `JobSeekerProfileBloc` → `DocumentUploadRequested`, `IntroVideoUploadRequested`, `ProfileSubmitRequested`, `ProfileSessionReset` (allows parallel document/video uploads and ensures `ProfileSessionReset` is never blocked behind an active upload)

### Staleness, Refresh `Completer`, Connectivity & Locale
- **Staleness:** `JobSeekerProfileBloc.refreshMinInterval` is `Duration(seconds: 30)`, tracked via `_lastProfileRefreshAt` and injectable `_now` clock for deterministic tests.
- **Refresh `Completer`:** `CompaniesBloc.fetch(isRefresh: true)` passes a `Completer<void>` and completes it inside `finally` so `RefreshIndicator.onRefresh` always completes even if a request is skipped or cancelled.
- **Connectivity restore:** `CompaniesBloc` listens to `internetConnectionService.connectivityRestoredStream`, ignores events while loading/loadingMore, and resets pagination to page 1. `JobSeekerProfileBloc` auto-retries initial load only when the initial load failed and session is active. `JobSeekerMainPage` also uses `InternetRestoreListener` to refresh `AuthBloc.getProfile()`.
- **Locale change:** `JobSeekerMainPage` listens to `AppBloc` locale changes, calls `sl<GetJobSeekerLookupsUseCase>().invalidateCache()`, refetches `CompaniesBloc` and `AuthBloc`, and dispatches `JobSeekerProfileEvent.localeChanged()`.

### Rebuild Control
- Use `BlocSelector` for single-slice reads (e.g., `CompaniesHeader` badge count, `JobSeekerMainPage` current tab index, `JobSeekerRequestStatusTile` status, `_VideoUploadProgressBar` upload progress).
- Use `BlocBuilder` / `BlocConsumer` **always** with `buildWhen:` for multi-field sections.
- Verified `job_seeker` counts: `BlocSelector<` = **6**, `BlocBuilder<` = **10**, `BlocConsumer<` = **1**, `BlocListener<` = **6**, `buildWhen:` = **11** (**zero** unguarded builders/consumers).
- Note: `job_seeker` BLoCs are plain `class` (not `final class`) so tests can use `MockBloc implements ...`.

---

## 5. UI Rules

- **Justified `StatefulWidget` hosts only:** Used only where widget lifecycle requires it — e.g., `_JobSeekerProfileSetupFormHost` (text controllers synced strictly on `hydrationVersion` so typing preserves cursor, selection, and focus), `JobSeekerCompaniesTab` (`ScrollController` + `ValueNotifier<bool>` back-to-top button), and `_JobSeekerMainView` (`InternetRestoreListener` lifecycle).
- **Plain `Scaffold` + responsive parity:** Use `Scaffold` with `SafeArea` and `Responsive.contentHorizontalPadding(MediaQuery.sizeOf(context).width)`. On `JobSeekerMainPage`, `extendBody: true` pairs with `FloatingBottomNavBar` inside `SafeArea(top: false)`.
- **Theme via `context`:** All colors/text styles/status colors come from `context.colors`, `context.statusColors`, and `context.textTheme`.
- **Native loading skeletons:** `CompaniesSliverList` (`lib/features/job_seeker/presentation/companies/widgets/companies_sliver_list.dart`) uses a native `RepaintBoundary` + `FadeTransition` placeholder sliver rather than `Skeletonizer.sliver` (which triggered `layer.dart:894: 'picture != null'` and secondary reentrant paint errors on Flutter 3.50.2).
- **l10n workflow:** Add every key to both `lib/l10n/intl_en.arb` and `lib/l10n/intl_ar.arb` with matching `{placeholder}` names, run `dart run intl_utils:generate`, and verify EN/AR parity via the audit script.

---

## 6. Migration Playbook (For the Next Feature)

Execute sequentially on one feature branch:

1. **Baseline & characterization tests:** Record `flutter analyze`, `flutter test` (no `.env`), audit counts, and `git status --short`. Add characterization tests pinning existing behavior before refactoring.
2. **Behavior inventory:** List every existing behavior (refresh, reconnect, locale switch, redirects, pagination, padding/safe-area params) and classify each as *preserve existing* or *approved new behavior*.
3. **Additive domain types:** Add pure `@freezed` entities, typed failures, `RequestCancellation` (reuse existing where shared), and `Either` usecase contracts without breaking callers.
4. **Atomic data/domain cutover:** Freeze models with `toEntity()`/`fromEntity()`, add explicit `FormData` builders, add exception → failure mapping, and add language/generation-guarded lookup caching.
5. **BLoC migration:** Convert events/states to `@freezed`, add event transformers (`droppable()`/`concurrent()`), staleness guards, `Completer` refresh safety, connectivity/locale handling, and singleton session reset (if shared).
6. **Pages & widgets per sub-feature:** Rename `*Screen` → `*Page`, switch `AppScaffold` → plain `Scaffold`, theme via `context`, split large widgets, convert to `BlocSelector` / `BlocBuilder(buildWhen:)`, update routes and tests in the same step.
7. **Sub-feature folder reorganization last:** Move-only reorganization of `presentation/`, `data/models/`, `domain/entities/`, and `domain/usecases/` (plus mirrored tests) so git tracks renames cleanly. Keep `.freezed.dart` beside source files.
8. **Feature audit script:** Adapt `tool/audit_job_seeker.ps1` for the feature (domain leaks, `S.current`, raw error strings, `shrinkWrap`, widget logic, `@freezed`, hardcoded colors/fonts/strings, legacy `*Screen` refs, ARB parity).
9. **Gate every step:** Whole-project `flutter analyze` and `flutter test` (without `.env`) must stay green after every task.
10. **Track & remove `@Deprecated` facades:** Keep temporary facades explicit during migration, remove all of them in the final UI task, and prove zero usages with grep.
11. **Manual device smoke matrix:** Test login, core forms, uploads, list pagination/refresh, locale switch AR/EN, connectivity loss/restore, logout → login as another account, and token-expiry forced logout.

---

## 7. Definition of Done & Anti-Patterns

### Reviewer Checklist
- [ ] All legacy `presentation/view/*_screen.dart` deleted; routes and tests reference `*_page.dart`.
- [ ] Zero `@Deprecated` migration facades left; grep proof recorded.
- [ ] Zero loose files inside `data/models/`, `domain/entities/`, or `domain/usecases/`; zero barrel files.
- [ ] `domain/` has zero imports from `data/`, `shared/data/`, `package:dio`, `dart:io`, `material_ui`, `CacheStorage`, or `S.current`.
- [ ] All models, entities (excl. enums/cancellation handle), events, and states are `@freezed`.
- [ ] Every `BlocBuilder` and `BlocConsumer` has `buildWhen:`; single-slice reads use `BlocSelector`.
- [ ] Shared singleton BLoCs are provided via `BlocProvider.value` and reset via `SessionManager.clearSession()` without lazy instantiation.
- [ ] Zero hardcoded colors, `fontFamily:`, raw `TextStyle(`, `fontSize:`, or hardcoded UI strings in `presentation/`.
- [ ] ARB EN/AR key and placeholder parity passes; generated files up to date.
- [ ] Whole-project `flutter analyze` and `flutter test` (without `.env`) pass; feature audit reports `0` violations.
- [ ] Manual device smoke matrix completed.

### Anti-Patterns to Reject
- Calling `S.current` in `data/`, repositories, or BLoCs.
- Storing raw `errorMessage` / `applyErrorMessage` / `successMessage` strings in BLoC state.
- Putting `sl<`, `SessionManager`, media pickers/scanners, or `.existsSync()` inside widgets.
- Hardcoding colors, font sizes, font families, or UI strings.
- Using `shrinkWrap: true` on scrollable lists inside scroll views.
- Leaving `BlocBuilder` / `BlocConsumer` without `buildWhen:` for multi-field state.
- Leaking `data/`, `package:dio`, `dart:io`, or UI formatting into `domain/`.
- Weakening characterization tests to make a failing gate pass.

---

## 8. `job_seeker` Final Reference Numbers

| Metric | Baseline (Task 0) | Final |
|---|---|---|
| Audit violations (`tool/audit_job_seeker.ps1 -ReportOnly`) | 258 | **0** (13 / 13 `[PASS]`) |
| Test suite (`flutter test`, without `.env`) | 275 | **329 / 329 passed** |
| ARB keys (EN / AR parity) | 406 / 406 | **413 / 413** |
| Legacy `*Screen` references (`job_seeker`, `route_generator.dart`, tests) | Present | **0** |
| `@Deprecated` facades in `lib/features/job_seeker/` | 18 (during refactor) | **0** |
| `flutter analyze` issues in `lib/features/job_seeker/` & `test/features/job_seeker/` | — | **0** |
