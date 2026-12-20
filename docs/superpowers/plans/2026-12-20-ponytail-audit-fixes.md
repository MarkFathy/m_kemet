# Ponytail Audit Fixes Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fix the 18 Must-Fix and Should-Fix bugs, security holes, leaks, and test/lean gaps identified in the 2026-12-20 ponytail-audit of `m_kemet`.

**Architecture:** Fixes are grouped into 9 independent, testable vertical slices (Security/Auth Headers, Push Device ID, Auth/Splash/Session, Navigation & Media Leaks, Company/Candidate Detail, Bookmarks, Notifications, Job Seeker Profile & Uploads, and Dead-Code Cleanup). Every fix follows strict TDD with `flutter_test` + `mocktail` + `bloc_test`, keeps existing Clean Architecture boundaries, and deletes code wherever possible.

**Tech Stack:** Flutter (Dart `^3.14.0`), `flutter_bloc`, `bloc_concurrency`, `dio`, `fpdart`, `get_it`, `flutter_secure_storage`, `shared_preferences`, `mocktail`, `bloc_test`.

**Spec:** Inline ponytail-audit report from 2026-12-20 (findings #1–#18).

## Global Constraints

- Dart SDK `^3.14.0`; `analysis_options.yaml` enforces strict casts/inference/raw types, `always_use_package_imports`, `prefer_single_quotes`, `require_trailing_commas`, `avoid_catches_without_on_clauses`, `cancel_subscriptions`, and `close_sinks`.
- Every task must leave `flutter analyze` at 0 issues and `flutter test` at 100% passing.
- Do not add new third-party dependencies.
- Keep user-facing strings localized in both `lib/l10n/intl_ar.arb` and `lib/l10n/intl_en.arb` when touching UI text.
- Prefer deleting unused code over adding wrappers or configuration.

## Review Focus

- Empty or non-HTTPS URLs passed to `authHeaders(url)` (e.g., `""`, `http://m-kemet.aqarmousa.com/x.png`, `https://evil.com/x.png`) must return `const {}` and never throw `FormatException`.
- App startup with a corrupted `FlutterSecureStorage` / `PlatformException` during `SplashScreen` must fall back to `NamedRoutes.userTypeSelection` instead of hanging forever.
- Concurrent `BookmarksToggleRequested` events for two different candidates must both reach the API and keep both UI states in sync.
- Failing a document/video re-upload when a previous upload already exists on the server must preserve the previous uploaded document and leave `isAnyDocumentUploading == false`.
- Deleting a notification and tapping "Undo" within the SnackBar window must never send a `DELETE` request to the server.

---

## File Structure

- **Modify:** `lib/src/core/network/auth_headers.dart` — scope Bearer header strictly to `https` + `ApiEndpoints.baseUrl` host.
- **Modify:** `lib/src/core/widgets/media/full_screen_image_viewer.dart`, `lib/src/core/widgets/media/image_preview_modal.dart`, `lib/src/core/widgets/media/video_preview_modal.dart` — use host-scoped `authHeaders(url)` and guard `VideoPlayerController` against unmount during async token fetch.
- **Modify:** `lib/src/core/services/notification_service.dart` — persist a `Random.secure()` device ID instead of Android `Build.ID`, fix `getDeviceToken()` double-register and failed `_initializing` cache.
- **Modify:** `lib/src/core/network/interceptors/auth_interceptor.dart` — skip refresh on `ApiEndpoints.logout`, forward `cancelToken`/progress callbacks on retry.
- **Modify:** `lib/src/features/auth/data/repositories/auth_repository_impl.dart`, `lib/src/features/auth/data/datasources/auth_local_data_source.dart`, `lib/src/features/auth/presentation/bloc/auth_bloc.dart` — block token persistence when `isVerified == false`, fix null-user `userType` default on fallback `getProfile()` failure, re-sync guest FCM token on `deleteAccount`.
- **Modify:** `lib/src/features/splash/presentation/splash_screen.dart` — catch storage errors and gate pending notification routes on `isLoggedIn`.
- **Modify:** `lib/src/core/navigation/navigator.dart`, `lib/src/core/navigation/route_generator.dart` — fix `Go.back()` root pop & null-safe `currentState`, collapse dead navigation abstraction (`constants/`, `helper/`, `page_router/`, `transition/`).
- **Modify:** `lib/src/features/company/presentation/view/company_main_screen.dart`, `lib/src/features/company/presentation/bloc/candidate_detail_bloc.dart` — hold mounted `CandidateSearchBloc`/`AuthBloc` instances for `_reloadData()`, match contact requests strictly by candidate ID / `userId`.
- **Modify:** `lib/src/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart`, `lib/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart` — cap N+1 detail enrichment concurrency, replace global `droppable()` with per-candidate in-flight guard.
- **Modify:** `lib/src/features/notifications/presentation/bloc/notifications_bloc.dart`, `lib/src/features/notifications/presentation/view/notifications_screen.dart`, `lib/src/features/notifications/data/datasources/notifications_remote_data_source.dart` — rollback optimistic mutations on API error, defer `DELETE` until SnackBar dismisses without Undo, respect backend opt-out on new devices.
- **Modify:** `lib/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart`, `lib/src/features/job_seeker/data/repositories/job_seeker_repository_impl.dart`, `lib/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart`, `lib/src/features/job_seeker/presentation/widgets/profile_setup/professional_selection_sheets.dart`, `lib/src/features/auth/presentation/view/register_screen.dart`, `lib/src/features/candidate_search/presentation/widgets/candidate_search_bar.dart` — propagate lookup/profile errors, make file size checks async inside `try/catch`, merge 4 duplicate upload handlers and preserve previous uploads on failure, make bottom sheets reactive with `BlocBuilder`.
- **Delete:** unused navigation abstraction files, `lib/src/features/job_seeker/domain/entities/job_seeker_profile_entity.dart`, `lib/src/features/job_seeker/presentation/widgets/profile_setup/important_info_notice_card.dart`, and unused symbols verified in audit.
- **Create tests:** `test/core/auth_headers_test.dart`, `test/core/auth_interceptor_test.dart`, `test/core/notification_device_id_test.dart`, `test/features/bookmarks/bookmarks_bloc_test.dart`, `test/features/notifications/notifications_bloc_test.dart`, `test/features/job_seeker/job_seeker_profile_bloc_test.dart`, `test/features/job_seeker/get_job_seeker_lookups_usecase_test.dart`.

---

### Task 1: Scope `authHeaders(url)` to API Host and Fix VideoPlayerController Leak

**Files:**
- Modify: `lib/src/core/network/auth_headers.dart:1-8`
- Modify: `lib/src/core/widgets/media/full_screen_image_viewer.dart:145-155`
- Modify: `lib/src/core/widgets/media/image_preview_modal.dart:142-152`
- Modify: `lib/src/core/widgets/media/video_preview_modal.dart:67-112`
- Test: `test/core/auth_headers_test.dart`

**Interfaces:**
- Produces: `Map<String, String> authHeaders(String url)` in `package:m_kemet/src/core/network/auth_headers.dart`

- [ ] **Step 1: Write the failing test**

Create `test/core/auth_headers_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/auth_headers.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';

void main() {
  tearDown(() => SessionManager.updateCachedAccessToken(null));

  test('attaches Bearer token only for https URLs on the API host', () {
    SessionManager.updateCachedAccessToken('secret-jwt');

    expect(
      authHeaders('${ApiEndpoints.baseUrl}/storage/avatar.jpg'),
      {'Authorization': 'Bearer secret-jwt'},
    );
    expect(authHeaders('https://cdn.example.com/avatar.jpg'), isEmpty);
    expect(authHeaders('http://m-kemet.aqarmousa.com/avatar.jpg'), isEmpty);
    expect(authHeaders(''), isEmpty);
    expect(authHeaders(':::invalid-uri:::'), isEmpty);
  });

  test('returns empty map when logged out', () {
    SessionManager.updateCachedAccessToken(null);
    expect(authHeaders('${ApiEndpoints.baseUrl}/storage/avatar.jpg'), isEmpty);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/auth_headers_test.dart`
Expected: FAIL (compile error: `authHeaders` takes 0 positional arguments).

- [ ] **Step 3: Implement `authHeaders(String url)` and update all 3 media viewers**

1. In `lib/src/core/network/auth_headers.dart`, change signature to `Map<String, String> authHeaders(String url)`. Parse `Uri.tryParse(url)`; return `const {}` unless `uri != null && uri.scheme == 'https' && uri.host == _apiHost` (where `_apiHost = Uri.parse(ApiEndpoints.baseUrl).host`) and `SessionManager.cachedAccessToken` is non-empty.
2. Update `full_screen_image_viewer.dart:149` and `image_preview_modal.dart:146` to pass `httpHeaders: authHeaders(url)`.
3. In `video_preview_modal.dart:67-112`, replace the inline host check + `AuthLocalDataSource().getAccessToken()` call with `authHeaders(widget.videoUrl)` (synchronous, eliminating the unmount-during-await leak), and if `!mounted` after `await controller.initialize()`, call `unawaited(controller.dispose())` and return.

- [ ] **Step 4: Run tests and analyzer**

Run: `flutter test test/core/auth_headers_test.dart; flutter analyze`
Expected: PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add lib/src/core/network/auth_headers.dart lib/src/core/widgets/media/full_screen_image_viewer.dart lib/src/core/widgets/media/image_preview_modal.dart lib/src/core/widgets/media/video_preview_modal.dart test/core/auth_headers_test.dart
git commit -m "fix(security): scope auth headers to API host and prevent video controller leak"
```

---

### Task 2: Fix Android `device_id` Collision and `NotificationService` Initialization Races

**Files:**
- Modify: `lib/src/core/services/notification_service.dart:48-55, 188-235, 310-326`
- Test: `test/core/notification_device_id_test.dart`

**Interfaces:**
- Produces: `static String generateRandomDeviceId({Random? random})` (visible for testing) in `NotificationService` returning `'kemet_<32-hex-chars>'` using `Random.secure()`.

- [ ] **Step 1: Write the failing test**

Create `test/core/notification_device_id_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';

void main() {
  test('generateRandomDeviceId produces unique 32-hex kemet_ IDs', () {
    final a = NotificationService.generateRandomDeviceId();
    final b = NotificationService.generateRandomDeviceId();

    expect(a, matches(RegExp(r'^kemet_[0-9a-f]{32}$')));
    expect(b, matches(RegExp(r'^kemet_[0-9a-f]{32}$')));
    expect(a, isNot(equals(b)));
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/notification_device_id_test.dart`
Expected: FAIL (`generateRandomDeviceId` not defined).

- [ ] **Step 3: Fix `NotificationService`**

In `lib/src/core/services/notification_service.dart`:
1. On line `50`, clear `_initializing = null` in `catchError` so a transient init failure can be retried.
2. In `getDeviceId()` (`:188-235`), remove the `androidInfo.id` (`Build.ID`) and `webInfo.userAgent.hashCode` branches; keep `iosInfo.identifierForVendor` on iOS and use `generateRandomDeviceId()` (16 bytes from `Random.secure()`, persisted to `SecureStorage` + `CacheStorage`) for Android/other platforms.
3. In `getDeviceToken()` (`:310-326`), re-check `if (_cachedFcmToken != null && _cachedFcmToken!.isNotEmpty) return _cachedFcmToken;` right after `await initialize();` before calling `messaging.register()` a second time.

- [ ] **Step 4: Run tests and analyzer**

Run: `flutter test test/core/notification_device_id_test.dart; flutter analyze`
Expected: PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add lib/src/core/services/notification_service.dart test/core/notification_device_id_test.dart
git commit -m "fix(notifications): stop Android Build.ID device_id collisions and double FCM registration"
```

---

### Task 3: Harden Auth Session Persistence, Logout Interceptor, Delete Account FCM Sync, and Splash Fallback

**Files:**
- Modify: `lib/src/features/auth/data/repositories/auth_repository_impl.dart:130-168`
- Modify: `lib/src/features/auth/data/datasources/auth_local_data_source.dart:28-40`
- Modify: `lib/src/features/auth/presentation/bloc/auth_bloc.dart:982-1017`
- Modify: `lib/src/core/network/interceptors/auth_interceptor.dart:57-67, 176-198`
- Modify: `lib/src/features/splash/presentation/splash_screen.dart:36-78`
- Modify: `test/features/auth/auth_repository_impl_test.dart`
- Modify: `test/features/auth/auth_bloc_test.dart`
- Create: `test/core/auth_interceptor_test.dart`

**Interfaces:**
- Preserves existing `AuthRepository` and `AuthInterceptor` public signatures.

- [ ] **Step 1: Write the failing tests**

1. Add tests to `test/features/auth/auth_repository_impl_test.dart`:
   - `login returns requiresOtp: true and does NOT call saveAuthSession when user.isVerified is false even if accessToken is present`.
   - `login clears session and returns Left(ServerFailure) when user is null, getProfile() throws, and expectedUserType is employer`.
2. Create `test/core/auth_interceptor_test.dart`:
   - `onError does not attempt token refresh on 401 from ApiEndpoints.logout`.
   - `onError refreshes token once on 401 and forwards cancelToken on retry`.
   - `onError does not retry a second time when _auth_retried is already true`.
3. Create `test/features/splash/splash_screen_test.dart`:
   - `navigates to userTypeSelection instead of hanging when session storage throws PlatformException`, and does not push pending notification routes while logged out.

- [ ] **Step 2: Run tests to verify they fail**

Run: `flutter test test/features/auth/auth_repository_impl_test.dart test/core/auth_interceptor_test.dart`
Expected: FAIL on the new assertions.

- [ ] **Step 3: Implement minimal fixes**

1. `auth_repository_impl.dart:132`: change guard to `if (result.requiresOtp || !hasToken || result.user?.isVerified == false)`.
2. `auth_local_data_source.dart:33-38`: pass `userType: user == null ? null : (user.userType == UserType.employer ? 'employer' : 'job_seeker')`.
3. `auth_repository_impl.dart:143-168`: if `user == null` after fallback `getProfile()` and `expectedUserType != null`, `await localDataSource.clearAuthSession()` and return `Left(ServerFailure(...))`.
4. `auth_bloc.dart:1010`: call `_syncFcmTokenSafely();` after emitting `AuthStatus.unauthenticated` in `_onDeleteAccount`.
5. `auth_interceptor.dart:57-66`: add `path.contains(ApiEndpoints.logout)` to `isAuthEndpoint`; in `_retryRequest` (`:182-197`), forward `cancelToken: requestOptions.cancelToken`, `onSendProgress: requestOptions.onSendProgress`, `onReceiveProgress: requestOptions.onReceiveProgress`.
6. `splash_screen.dart:36-78`: wrap `_resolveDestination()` in `try/catch` returning `NamedRoutes.userTypeSelection` on error, and only call `consumePendingNotificationRoute()` when `isLoggedIn` is `true` (otherwise clear pending route).

- [ ] **Step 4: Run tests and analyzer**

Run: `flutter test test/features/auth/ test/core/auth_interceptor_test.dart; flutter analyze`
Expected: PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add lib/src/features/auth/ lib/src/core/network/interceptors/auth_interceptor.dart lib/src/features/splash/presentation/splash_screen.dart test/features/auth/ test/core/auth_interceptor_test.dart
git commit -m "fix(auth): block unverified token persistence, fix role fallback, logout 401, and splash error handling"
```

---

### Task 4: Fix `Go.back()` Root Pop and Collapse Dead Navigation Abstraction

**Files:**
- Modify: `lib/src/core/navigation/navigator.dart`
- Modify: `lib/src/core/navigation/route_generator.dart`
- Delete: `lib/src/core/navigation/constants/` (4 files), `lib/src/core/navigation/helper/` (5 files), `lib/src/core/navigation/page_router/` (6 files), `lib/src/core/navigation/transition/` (9 files)
- Create: `test/core/navigator_test.dart`

**Interfaces:**
- Produces: `Go.navigatorKey`, `Go.toNamed`, `Go.offNamed`, `Go.offAllNamed`, `Go.back`, `Go.canPop` (null-safe on `currentState`), and `RouterGenerator.getRoute(RouteSettings settings)` with the same RTL-aware slide transition.

- [ ] **Step 1: Write the failing test**

Create `test/core/navigator_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';

void main() {
  testWidgets('Go.back() does not pop the root route when canPop is false', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: Go.navigatorKey,
        home: const Scaffold(body: Text('Root')),
      ),
    );

    expect(Go.canPop, isFalse);
    Go.back();
    await tester.pumpAndSettle();

    expect(find.text('Root'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/navigator_test.dart`
Expected: FAIL (root route gets popped or throws).

- [ ] **Step 3: Fix `Go` and simplify `RouterGenerator`**

1. In `navigator.dart`: make `canPop => _navigatorKey.currentState?.canPop() ?? false;`, make `back()` check `if (canPop) _navigatorKey.currentState?.pop(result);`, make `toNamed`/`offNamed`/`offAllNamed` null-safe (`_navigatorKey.currentState?.pushNamed...`), pass `arguments` directly (no `NamedRouteArgs` wrapper), and delete unused `Go.to`, `Go.off`, `Go.offAll`, `Go.mayPop`, `pageRouter`.
2. In `route_generator.dart`: add a single `_buildRoute(Widget page, RouteSettings settings)` helper returning the existing RTL-aware `PageRouteBuilder` (300ms slide + easeOutCubic), and delete the 24 unused files under `constants/`, `helper/`, `page_router/`, `transition/`.

- [ ] **Step 4: Run full test suite and analyzer**

Run: `flutter test; flutter analyze`
Expected: All tests PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add -A lib/src/core/navigation/ test/core/navigator_test.dart
git commit -m "fix(navigation): guard Go.back on root route and remove dead router abstraction"
```

---

### Task 5: Fix `CompanyMainScreen` Orphan BLoC Leak and `CandidateDetailBloc` ID/Name Collision

**Files:**
- Modify: `lib/src/features/company/presentation/view/company_main_screen.dart:35-100`
- Modify: `lib/src/features/company/presentation/bloc/candidate_detail_bloc.dart:68-125, 185-265`
- Modify: `test/features/company/candidate_detail_cubit_test.dart`

**Interfaces:**
- Preserves `CandidateDetailBloc` and `CompanyMainScreen` public APIs.

- [ ] **Step 1: Write the failing test**

Add to `test/features/company/candidate_detail_cubit_test.dart`:
- `does NOT mark candidate #5 as contact-requested when request #5 belongs to candidate #42`.
- `does NOT mark candidate #99 ("أحمد محمد") as contact-requested when candidate #10 ("أحمد محمد") was requested`.
- `does NOT overwrite isContactRequestSent: true back to false when a slower fetch finishes after sendContactRequest succeeds`.

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/company/candidate_detail_cubit_test.dart`
Expected: FAIL on the 3 new tests.

- [ ] **Step 3: Implement minimal fixes**

1. In `candidate_detail_bloc.dart`:
   - Remove `'${r.id}' == state.candidate.id` (`:198-201`) and `normalizeArabic(r.name) == ...` (`:202-208`), matching strictly by `r.candidate?.id == state.candidate.id` or non-null `r.candidate?.userId == state.candidate.userId`.
   - Stop caching candidate names in `_cacheCandidateRequested` / `_clearAllCandidateCache` (cache strictly by `id` and `userId`).
   - In `_onFetchRequested`, do not downgrade `isContactRequestSent` to `false` if `state.isContactRequestSent || state.isSendingContactRequest`.
2. In `company_main_screen.dart`:
   - Instantiate `late final CandidateSearchBloc _searchBloc = sl<CandidateSearchBloc>();` and `late final AuthBloc _authBloc = sl<AuthBloc>();` in `_CompanyMainScreenState`, provide them with `BlocProvider.value`, call them in `_reloadData()`, and close both in `dispose()`.

- [ ] **Step 4: Run tests and analyzer**

Run: `flutter test test/features/company/; flutter analyze`
Expected: PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add lib/src/features/company/presentation/view/company_main_screen.dart lib/src/features/company/presentation/bloc/candidate_detail_bloc.dart test/features/company/candidate_detail_cubit_test.dart
git commit -m "fix(company): eliminate orphan reload blocs and false contact-request matches"
```

---

### Task 6: Fix `BookmarksBloc` Concurrent Toggles and Cap N+1 Enrichment Storm

**Files:**
- Modify: `lib/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart:15-160`
- Modify: `lib/src/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart:30-48`
- Create: `test/features/bookmarks/bookmarks_bloc_test.dart`

**Interfaces:**
- Preserves `BookmarksBloc` events/state; replaces `droppable()` with per-candidate in-flight tracking (`Set<String> _inFlightIds`).

- [ ] **Step 1: Write the failing test**

Create `test/features/bookmarks/bookmarks_bloc_test.dart`:
- `toggling two different candidates concurrently invokes toggleBookmarkUseCase for both`.
- `toggling the same candidate twice while in flight ignores the duplicate`.
- `reverts optimistic bookmark change and emits errorMessage on Left(Failure)`.
- `uses confirmedCandidate.isSaved (not optimistic flag) for successMessage`.

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/bookmarks/bookmarks_bloc_test.dart`
Expected: FAIL (second candidate's toggle is dropped by `droppable()`).

- [ ] **Step 3: Implement minimal fixes**

1. In `bookmarks_bloc.dart`: remove `transformer: droppable()` on `BookmarksToggleRequested`, track `final Set<String> _inFlightCandidateIds = {};`, return early if already in flight, clean up in `finally`, clear `successMessage`/`errorMessage` at event start, and compute `successMessage` from `confirmedCandidate.isSaved`.
2. In `bookmarks_remote_data_source.dart:30-46`: batch detail enrichment to at most 4 concurrent requests per chunk instead of unbounded `Future.wait` over all N items.

- [ ] **Step 4: Run tests and analyzer**

Run: `flutter test test/features/bookmarks/bookmarks_bloc_test.dart; flutter analyze`
Expected: PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add lib/src/features/bookmarks/ test/features/bookmarks/bookmarks_bloc_test.dart
git commit -m "fix(bookmarks): allow concurrent toggles across candidates and bound N+1 enrichment"
```

---

### Task 7: Fix `NotificationsBloc` Rollback, Real Undo Delete, and Opt-Out Sync

**Files:**
- Modify: `lib/src/features/notifications/presentation/bloc/notifications_bloc.dart:128-292`
- Modify: `lib/src/features/notifications/presentation/view/notifications_screen.dart:85-114`
- Modify: `lib/src/features/notifications/data/datasources/notifications_remote_data_source.dart:170-192`
- Create: `test/features/notifications/notifications_bloc_test.dart`

**Interfaces:**
- Preserves `NotificationsBloc` events; adds `NotificationsDeleteCommitted(String id)` (or keeps `NotificationsDeleteRequested` for commit and `NotificationsLocalRemoved` for optimistic hide before SnackBar closes).

- [ ] **Step 1: Write the failing test**

Create `test/features/notifications/notifications_bloc_test.dart`:
- `loadNotificationStatus with empty local cache adopts backend false without calling setNotificationStatusUseCase(true)`.
- `deleteAll rolls back notifications and emits errorMessage (not successMessage) when API returns Left(Failure)`.
- `markAllRead rolls back read flags and emits errorMessage when API returns Left(Failure)`.
- `deleteNotification rolls back notification when API returns Left(Failure)`.

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/notifications/notifications_bloc_test.dart`
Expected: FAIL (status pushes `true` to backend; deleteAll/markAllRead ignore `Left`).

- [ ] **Step 3: Implement minimal fixes**

1. `notifications_remote_data_source.dart:187`: rethrow errors in `getNotificationStatus()` instead of returning `true`.
2. `notifications_bloc.dart:128-170`: when `localVal == null`, write `backendEnabled` to `CacheStorage` and emit it—never push `true` to backend.
3. `notifications_bloc.dart:223-290`: snapshot `previous = state.notifications`, inspect `Either` from mark-read, mark-all-read, delete, and delete-all; restore `previous` + emit `errorMessage` on `Left`, and emit `successMessage` only on `Right`.
4. `notifications_screen.dart:85-114`: compute the real index in `state.notifications`, remove locally on swipe, capture the bloc reference before showing the SnackBar, restore on Undo tap, and dispatch server delete only in `snackBarController.closed.then((reason) { if (reason != SnackBarClosedReason.action) bloc.add(...); })`.

- [ ] **Step 4: Run tests and analyzer**

Run: `flutter test test/features/notifications/notifications_bloc_test.dart; flutter analyze`
Expected: PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add lib/src/features/notifications/ test/features/notifications/notifications_bloc_test.dart
git commit -m "fix(notifications): rollback failed mutations, defer delete for real Undo, and respect opt-out"
```

---

### Task 8: Fix Job Seeker Lookup/Profile Error Propagation, Upload Failure State, and Reactive Selection Sheets

**Files:**
- Modify: `lib/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart:45-85`
- Modify: `lib/src/features/job_seeker/data/repositories/job_seeker_repository_impl.dart:68-122`
- Modify: `lib/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart:215-240, 339-632`
- Modify: `lib/src/features/job_seeker/presentation/widgets/profile_setup/professional_selection_sheets.dart:390-510`
- Modify: `lib/src/features/auth/presentation/view/register_screen.dart:153-211`
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_search_bar.dart:83-99`
- Create: `test/features/job_seeker/get_job_seeker_lookups_usecase_test.dart`
- Create: `test/features/job_seeker/job_seeker_profile_bloc_test.dart`

**Interfaces:**
- Preserves all public BLoC/UseCase/Repository signatures; extracts private `_uploadDocument` helper in `JobSeekerProfileBloc`.

- [ ] **Step 1: Write the failing tests**

1. Create `test/features/job_seeker/get_job_seeker_lookups_usecase_test.dart`:
   - `returns Left(Failure) when required lookups fail instead of Right with empty lists`.
2. Create `test/features/job_seeker/job_seeker_profile_bloc_test.dart`:
   - `loadInitialData emits profileFetchStatus.failure when getCandidateProfileUseCase fails with 500 (non-404)`.
   - `loadInitialData emits profileFetchStatus.success with null profileDetail when getCandidateProfileUseCase fails with 404`.
   - `failed re-upload preserves previously uploaded document and clears uploading flag`.
3. Add test to `test/features/job_seeker/upload_size_guard_test.dart`:
   - `uploadDocument returns Left(ServerFailure) instead of throwing when file does not exist`.

- [ ] **Step 2: Run tests to verify they fail**

Run: `flutter test test/features/job_seeker/get_job_seeker_lookups_usecase_test.dart test/features/job_seeker/job_seeker_profile_bloc_test.dart test/features/job_seeker/upload_size_guard_test.dart`
Expected: FAIL on the new assertions.

- [ ] **Step 3: Implement minimal fixes**

1. `get_job_seeker_lookups_usecase.dart`: capture the first `Failure` across the required lookups (`professions`, `experienceLevels`, `qualifications`, `countries`) and return `Left(firstFailure)` when any fails (and remove unused `getGenders()` call).
2. `job_seeker_repository_impl.dart:73, 100`: replace `file.lengthSync()` with `await file.length()` inside `try/catch`, returning `Left(ServerFailure(...))` if the file is missing/unreadable.
3. `job_seeker_profile_bloc.dart`:
   - In `_onLoadInitialData` (`:224-234`), only map 404 to `LoadingStatus.success` with `profileDetail: null`; emit `LoadingStatus.failure` + `errorMessage` for other errors.
   - Extract a shared `_uploadDocument(...)` helper for personal photo, national ID, passport, and CV (removing ~140 duplicated lines) and preserve existing `uploaded*` + `local*Path` on upload failure (same for `_onIntroVideoUpload`).
4. Wrap bottom sheet contents in `BlocBuilder` in `professional_selection_sheets.dart` (target countries), `register_screen.dart` (country & gender sheets), and `candidate_search_bar.dart` (filter sheet) so loading/selection updates live.

- [ ] **Step 4: Run tests and analyzer**

Run: `flutter test test/features/job_seeker/ test/features/auth/ test/features/candidate_search/; flutter analyze`
Expected: PASS and `No issues found!`.

- [ ] **Step 5: Commit**

```bash
git add lib/src/features/job_seeker/ lib/src/features/auth/presentation/view/register_screen.dart lib/src/features/candidate_search/presentation/widgets/candidate_search_bar.dart test/features/job_seeker/
git commit -m "fix(job_seeker): propagate lookup/profile errors, protect uploads, and make sheets reactive"
```

---

### Task 9: Clean Up Dead Code, Unused Registrations, and Unpinned `vector_graphics`

**Files:**
- Delete: `lib/src/features/job_seeker/domain/entities/job_seeker_profile_entity.dart`
- Delete: `lib/src/features/job_seeker/presentation/widgets/profile_setup/important_info_notice_card.dart`
- Modify: `lib/src/core/di/core_di.dart:24` (remove unused `FlutterSecureStorage` registration)
- Modify: `lib/src/core/network/dio_client.dart:75-79` (remove unused `attachStabilityInterceptor`)
- Modify: `lib/src/core/services/session_manager.dart:144-169` (remove unused `checkAndSyncJobSeekerProfileCompleted`)
- Modify: `lib/src/features/company/data/datasources/candidate_local_data_source.dart`, `candidate_remote_data_source.dart`, `candidate_repository_impl.dart`, `candidate_repository.dart` (remove unused `toggleSaveCandidate`)
- Modify: `pubspec.yaml:68` (pin `vector_graphics` to the caret version in `pubspec.lock`)

**Interfaces:**
- Deletion only; no new public symbols.

- [ ] **Step 1: Pin `vector_graphics` and remove verified-unused files and methods**

Delete the two unused files and remove the verified zero-caller methods/registrations listed above. Pin `vector_graphics` in `pubspec.yaml` to match `pubspec.lock`.

- [ ] **Step 2: Run full test suite and static analysis**

Run: `flutter pub get; flutter analyze; flutter test`
Expected: `No issues found!` and all tests PASS.

- [ ] **Step 3: Commit**

```bash
git add -A
git commit -m "chore: remove dead code and pin vector_graphics dependency"
```
