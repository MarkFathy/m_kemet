# M-Kemet Core & Project Audit Fixes Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fix all 20 verified bugs, security/auth gaps, leaks, performance issues, and dead-code findings from the whole-project (core-focused) audit without regressing existing behavior.

**Architecture:** Apply targeted, behavior-preserving fixes grouped by core subsystem (notifications, networking/logging, DI/session tests, shared UI/media, image/video pipelines, config/validators, shared models/bookmarks, duplication cleanup, dead-code removal) with TDD tests pinning every bug before fixing it.

**Tech Stack:** Flutter, Dart 3 (`^3.14.0`), `material_ui`, `flutter_bloc`, `get_it`, `dio`, `fpdart`, `freezed`, `cached_network_image`, `awesome_notifications`, `firebase_messaging`, `mocktail`, `bloc_test`.

**Spec:** Section 1 of this document (the 2026-12-28 `/ponytail-audit` report covering whole project with focus on `lib/core/`).

---

## Global Constraints

- Always import `package:material_ui/material_ui.dart` — **never** `package:flutter/material.dart`.
- Always use `package:m_kemet/...` imports — no relative imports and no barrel files.
- Respect strict typing (`strict-casts`, `strict-inference`, `strict-raw-types`): explicit return types, `on Object catch (e)`, `unawaited(...)`, `prefer_single_quotes`, `require_trailing_commas`, `always_put_required_named_parameters_first`, no `print`.
- Never weaken existing tests or characterization assertions to make a gate pass.
- Gate every task with whole-project `flutter analyze` (0 issues) and `flutter test` (without `.env`, all passing) and record literal `git status --short`.
- Never run `git add`, `git commit`, `git push`, `git mv`, or open a PR — leave all changes uncommitted and unstaged for the user to review, stage, and commit.
- Run `dart run build_runner build --delete-conflicting-outputs` after modifying `@freezed` classes (`AppState` in Task 9).
- Run `flutter test test/core/bloc/bloc_selector_rebuild_test.dart test/core/responsive/responsive_layout_test.dart` after any state, list, or responsive change.

## Review Focus

- **Logged-out or employer notification tap:** Cold-start or background notification tap while logged out or logged in as an employer (`userType == 'employer'`) must never open `/notifications` while logged out or `/myContactRequests` for an employer (pinned in Task 1).
- **Concurrent 401 refresh & FormData retry:** Concurrent 401 responses while refreshing an expired token must send exactly one `/api/refresh-token` request, retry `FormData` uploads via `.clone()`, and trigger `_handleForceLogout` at most once on 401/403 refresh rejection while NOT logging out on transient network errors (pinned in Task 3).
- **Wrapped / compact secret log redaction:** Multi-line wrapped JWTs (>90 chars) and compact nested JSON maps printed by `PrettyDioLogger` must never expose raw `access_token`, `refresh_token`, `password`, or `fcm_token` values in debug logs (pinned in Task 2).
- **Document filter path safety:** Scanning a document whose cache file path has no extension or has a dot inside a parent directory (e.g. `/data/user/0/com.mkemet.app/cache/scan_1`) must write enhanced output to `Directory.systemTemp` without overwriting the original or failing on parent-path regex replacement (pinned in Task 5).
- **Singleton lifecycle safety:** Unmounting and remounting `MyApp` (or calling `sl.reset()`) must never close the shared `AppBloc` prematurely or leak `InternetConnectionService` timers/subscriptions (pinned in Task 3).

---

## Section 1: Audit Findings Summary Table

Baseline checks on 2026-12-28:
- `flutter analyze`: **No issues found!** (87.8s)
- `flutter test` (without `.env`): **412 / 412 passed** (42s)

| # | Severity | Finding | File(s) | Owning Task |
|---|---|---|---|---|
| 1 | Must fix | Foreground push notification silently triggers `sl<NotificationsBloc>().loadNotifications()` even when logged out or never visited | `lib/core/services/notification_service.dart`, `lib/core/di/notifications_di.dart` | Task 1 |
| 2 | Must fix | Tapping a `contact_request` push notification routes employers to job-seeker page and logged-out users to protected routes | `lib/core/services/notification_service.dart` | Task 1 |
| 3 | Must fix | `DioClient._redactedLog` misses wrapped multiline JWTs and compact unquoted maps printed by `PrettyDioLogger` | `lib/core/network/dio_client.dart` | Task 2 |
| 4 | Must fix | `AppUpgradeAlert` wraps the entire app in `Theme.copyWith(...)` and overrides `dialogTheme` & `textButtonTheme` globally | `lib/core/widgets/layout/app_upgrade_alert.dart` | Task 4 |
| 5 | Must fix | `CachedAvatar` and `VideoThumbnailPreview` call `CachedNetworkImage` without `httpHeaders: authHeaders(...)` | `lib/core/widgets/media/cached_avatar.dart`, `lib/core/widgets/media/video_thumbnail_preview.dart` | Task 4 |
| 6 | Must fix | `DocumentFilterHelper` replaces the last extension regex across the full path (can corrupt parent dir or overwrite original) and ignores EXIF orientation & 1×1 images | `lib/core/utils/document_filter_helper.dart` | Task 5 |
| 7 | Must fix | `CropImageModal._loadImageBytes` has no error handling (spins forever on missing/unreadable file) and `onCropped` lacks a `mounted` check | `lib/core/widgets/media/crop_image_modal.dart` | Task 5 |
| 8 | Must fix | `ErrorInterceptor._toNetworkException` hardcodes Arabic messages inside `core/` and `_extractMessage` throws on non-String `message` skipping `error`/`title` | `lib/core/network/interceptors/error_interceptor.dart` | Task 2 |
| 9 | Must fix | `Validators.validatePhone` accepts `"1-------"` (checks `val.length >= 8`, not digit count) and `validatePhoneOrNull` has a `\0` escape typo | `lib/core/utils/validators.dart` | Task 6 |
| 10 | Must fix | `MyApp` wraps singleton `sl<AppBloc>()` in `BlocProvider(create: ...)` which closes it on unmount; `core_di` has no `dispose:` for `AppBloc` or `InternetConnectionService` | `lib/app.dart`, `lib/core/di/core_di.dart` | Task 3 |
| 11 | Must fix | `CandidateModel.toJson`/`fromJson` drops `videoThumbnailUrl`, `currentCountryFlag`, `isContactRequested`, `contactRequestStatus`; `CountryModel.fromJson` crashes on String `id` | `lib/shared/data/models/candidate_model.dart`, `lib/shared/data/models/country_model.dart` | Task 7 |
| 12 | Must fix | `BookmarksRepositoryImpl.toggleBookmark` inserts an empty `CandidateEntity(name: '', profession: '')` stub into local cache instead of the returned candidate | `lib/features/bookmarks/data/datasources/bookmarks_local_data_source.dart`, `lib/features/bookmarks/data/repositories/bookmarks_repository_impl.dart` | Task 7 |
| 13 | Should fix | High-risk `AuthInterceptor` refresh/retry/force-logout and `SessionManager` flows lack unit tests | `test/core/network/auth_interceptor_test.dart`, `test/core/services/session_manager_test.dart` | Task 3 |
| 14 | Should fix | `InternetConnectionService` polls every 5s while idle, treats `[wifi, none]` as offline, and uses `1 << 62` sentinel | `lib/core/services/internet_connection_service.dart` | Task 6 |
| 15 | Should fix | Uncancelled timers/subscriptions: `VideoPreviewModal` `Future.delayed` & `seekTo`, `InternetRestoreListener` repeat calls, `NotificationService` FCM stream subscriptions | `lib/core/widgets/media/video_preview_modal.dart`, `lib/core/widgets/connectivity/internet_restore_listener.dart`, `lib/core/services/notification_service.dart` | Tasks 1 & 5 |
| 16 | Should fix | `AppTheme` allocates a dead `BuildContext` field via `Go.navigatorKey.currentContext!` and rebuilds `ThemeData` on every getter read; `CacheStorage` uses `late final` and silently drops unsupported types | `lib/core/theme/app_theme.dart`, `lib/core/services/cache_service.dart` | Task 6 |
| 17 | Should fix | 5 near-identical copies of `RequestCancellation` across features; `AuthRepositoryImpl` imports `Go.navigatorKey` and `S.maybeOf` with Arabic fallback strings | `lib/core/network/request_cancellation.dart`, `lib/features/*/domain/entities/shared/request_cancellation.dart`, `lib/features/auth/data/repositories/auth_repository_impl.dart`, `lib/features/auth/presentation/shared/bloc/auth_bloc.dart` | Task 8 |
| 18 | Should fix | Verified dead files, dead fields/methods, and unused dev dependency (`json_serializable`) | See Task 9 file list | Task 9 |
| 19 | Nice to have | `MediaCompressionService` rewrites small already-compressed JPEGs to a larger temp file | `lib/core/services/media_compression_service.dart` | Task 5 |
| 20 | Nice to have | `FloatingBottomNavBar` divides by zero on empty `items`; `CustomBackButton` boots logged-in users to `userTypeSelection` when stack is empty; `Validators.validatePassword` uses Arabic fallback | `lib/core/widgets/layout/floating_bottom_nav_bar.dart`, `lib/core/widgets/buttons/custom_back_button.dart`, `lib/core/utils/validators.dart` | Tasks 4 & 6 |

---

## Section 2: Implementation Tasks

### Task 1: Auth-Gate & Role-Route Push Notifications and Clean Up FCM Subscriptions (Findings #1, #2, #15c)

**Files:**
- Modify: `lib/core/di/notifications_di.dart`
- Modify: `lib/core/services/notification_service.dart`
- Modify: `test/core/services/notification_device_id_test.dart` (or create `test/core/services/notification_service_test.dart`)

**Interfaces:**
- Consumes: `SessionManager.cachedAccessToken`, `SessionManager.isLoggedIn()`, `SessionManager.getUserType()`, `NamedRoutes`.
- Produces:
  - `void refreshNotificationsIfActive()` in `lib/core/di/notifications_di.dart`
  - `NotificationService.resolveNotificationRoute({required Map<String, dynamic> data, required bool isLoggedIn, required String? userType}) -> NamedRoutes?` (`@visibleForTesting`)

- [ ] **Step 1: Write failing tests in `test/core/services/notification_service_test.dart`**

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/notifications_di.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/services/notification_service.dart';
import 'package:m_kemet/core/services/session_manager.dart';

void main() {
  tearDown(() => SessionManager.updateCachedAccessToken(null));

  group('NotificationService.resolveNotificationRoute', () {
    test('returns null when logged out regardless of payload type', () {
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'contact_request'},
          isLoggedIn: false,
          userType: 'job_seeker',
        ),
        isNull,
      );
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'general'},
          isLoggedIn: false,
          userType: null,
        ),
        isNull,
      );
    });

    test('routes contact_request to companyMain for employer and myContactRequests for job_seeker', () {
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'contact_request'},
          isLoggedIn: true,
          userType: 'employer',
        ),
        NamedRoutes.companyMain,
      );
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'request'},
          isLoggedIn: true,
          userType: 'job_seeker',
        ),
        NamedRoutes.myContactRequests,
      );
    });

    test('routes non-request notifications to notifications when logged in', () {
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'system'},
          isLoggedIn: true,
          userType: 'employer',
        ),
        NamedRoutes.notifications,
      );
    });
  });

  test('refreshNotificationsIfActive is a no-op when inactive or logged out', () {
    SessionManager.updateCachedAccessToken(null);
    expect(refreshNotificationsIfActive, returnsNormally);
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

Run: `flutter test test/core/services/notification_service_test.dart`
Expected: FAIL with undefined `resolveNotificationRoute` and `refreshNotificationsIfActive`.

- [ ] **Step 3: Add `refreshNotificationsIfActive()` to `lib/core/di/notifications_di.dart`**

Check `_activeNotificationsBloc` (non-null and `!bloc.isClosed`) and `SessionManager.cachedAccessToken` (non-null and `.isNotEmpty`) before calling `unawaited(bloc.loadNotifications())`. Clear `_activeNotificationsBloc = null` if `bloc.isClosed`. Never call `sl<NotificationsBloc>()`.

- [ ] **Step 4: Update `lib/core/services/notification_service.dart`**

1. Replace the `sl.isRegistered<NotificationsBloc>()` / `sl<NotificationsBloc>().loadNotifications()` block in `FirebaseMessaging.onMessage.listen` with `refreshNotificationsIfActive()`.
2. Add `@visibleForTesting static NamedRoutes? resolveNotificationRoute({required Map<String, dynamic> data, required bool isLoggedIn, required String? userType})`.
3. Store `_pendingNotificationData` (or resolve route in `_handleNotificationClick` / `consumePendingNotificationRoute`) so `consumePendingNotificationRoute()` awaits `SessionManager.isLoggedIn()` and `SessionManager.getUserType()`, clears pending data if logged out, and navigates only to the role-appropriate route returned by `resolveNotificationRoute(...)`.
4. Store `StreamSubscription<RemoteMessage>? _onMessageSub`, `StreamSubscription<RemoteMessage>? _onMessageOpenedSub`, and `StreamSubscription<String>? _onRegisteredSub`; cancel any existing subscriptions before attaching and guard with `_fcmListenersAttached` so retries cannot duplicate listeners.

- [ ] **Step 5: Run targeted tests**

Run: `flutter test test/core/services/notification_service_test.dart test/core/services/notification_device_id_test.dart`
Expected: PASS

- [ ] **Step 6: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`, uncommitted changes shown cleanly.

---

### Task 2: Fix Multiline/Compact Secret Redaction in `DioClient` and Localization/Parsing in `ErrorInterceptor` (Findings #3, #8)

**Files:**
- Modify: `lib/core/network/dio_client.dart`
- Modify: `lib/core/network/interceptors/error_interceptor.dart`
- Create: `test/core/network/dio_client_redaction_test.dart`
- Modify: `test/core/network/error_interceptor_test.dart`

**Interfaces:**
- Consumes: `Dio`, `PrettyDioLogger`, `NetworkException`, `NetworkErrorKind`.
- Produces:
  - `@visibleForTesting class LogRedactor` (or `DioClient.redactLogLine`) in `lib/core/network/dio_client.dart`
  - Empty `message: ''` on `NetworkException` instances emitted by `ErrorInterceptor._toNetworkException`

- [ ] **Step 1: Check `auth_l10n_mapper.dart` for any dependency on Arabic `NetworkException.message`**

Read `lib/features/auth/presentation/shared/` l10n mapper before editing `error_interceptor.dart` to confirm `NetworkException` is mapped by `kind` rather than raw `message`.

- [ ] **Step 2: Write failing tests in `test/core/network/dio_client_redaction_test.dart` and `test/core/network/error_interceptor_test.dart`**

In `dio_client_redaction_test.dart`, assert:
1. Single-line `"password": "mySecretPassword"` -> `"password": "***"`.
2. Wrapped 200-char JWT across 3 lines starting with `"access_token": "eyJhbGci...` redacts every continuation line until the closing quote.
3. Unquoted compact map `{access_token: secret123, password: pw, name: Alice}` redacts `access_token` and `password` while preserving `name: Alice`.

In `error_interceptor_test.dart`, assert:
1. Non-String `data: {'message': ['not', 'a', 'string'], 'error': 'Fallback error'}` extracts `'Fallback error'` instead of throwing and returning `err.message`.
2. `_toNetworkException` produces `NetworkException` with empty `message` (no hardcoded Arabic string).

- [ ] **Step 3: Run targeted tests to verify they fail**

Run: `flutter test test/core/network/dio_client_redaction_test.dart test/core/network/error_interceptor_test.dart`
Expected: FAIL

- [ ] **Step 4: Implement `LogRedactor` in `lib/core/network/dio_client.dart`**

- Pass `compact: false` to `PrettyDioLogger`.
- Implement a stateful line-by-line `LogRedactor` that:
  - Tracks `_inRedactedMultilineValue` when a sensitive JSON key opens a quoted value without a closing quote on the same line, replacing continuation lines with `***` until the closing quote (or next key boundary).
  - Redacts quoted `"key": "value"` and unquoted `key: value` for all sensitive keys (`password`, `password_confirmation`, `code`, `otp`, `token`, `access_token`, `refresh_token`, `fcm_token`, `id_token`, `jwt`, `authorization`, `api_key`, `secret`).
- Route `PrettyDioLogger.logPrint` through `_redactor.redact(object.toString())`.

- [ ] **Step 5: Update `lib/core/network/interceptors/error_interceptor.dart`**

- Change `_toNetworkException` to pass `message: ''` for `connectionError`, `connectionTimeout`, `receiveTimeout`, and `sendTimeout` (removing hardcoded Arabic literals).
- In `_extractMessage`, iterate `['message', 'error', 'title']` and return the first value where `val is String && val.trim().isNotEmpty` without casting non-String values.

- [ ] **Step 6: Run targeted tests**

Run: `flutter test test/core/network/dio_client_redaction_test.dart test/core/network/error_interceptor_test.dart`
Expected: PASS

- [ ] **Step 7: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`.

---

### Task 3: Fix `MyApp` Singleton `AppBloc` Ownership, Add `core_di` Dispose Callbacks, and Add `AuthInterceptor` & `SessionManager` Tests (Findings #10, #13)

**Files:**
- Modify: `lib/app.dart`
- Modify: `lib/core/di/core_di.dart`
- Modify: `test/core/network/auth_interceptor_test.dart`
- Create: `test/core/services/session_manager_test.dart`
- Create: `test/core/app_lifecycle_test.dart`

**Interfaces:**
- Consumes: `sl<AppBloc>()`, `InternetConnectionService.dispose()`, `AuthInterceptor`, `SessionManager`.
- Produces:
  - Proper DI `dispose:` callbacks for `InternetConnectionService` and `AppBloc` in `lib/core/di/core_di.dart`.
  - `MyApp` providing `sl<AppBloc>()` via `BlocProvider<AppBloc>.value` so unmounting never closes the singleton.
  - Injectable token storage hooks on `AuthInterceptor` (with defaults pointing to `SecureStorage` and `SessionManager`) so unit tests run deterministically without platform channels.

- [ ] **Step 1: Write failing tests**

1. Create `test/core/app_lifecycle_test.dart`: mount `MyApp` with a registered `AppBloc` and mock `IInternetConnectionService`, replace the root widget with `const SizedBox.shrink()`, and assert `sl<AppBloc>().isClosed` is `false`.
2. Expand `test/core/network/auth_interceptor_test.dart` to test:
   - 401 -> refreshes token once -> retries original request with new Bearer token -> resolves.
   - Two concurrent 401s share a single `/api/refresh-token` call.
   - 401 on a `FormData` upload retries using a cloned `FormData` without throwing already-finalized errors.
   - Refresh endpoint returning 401/403 triggers force-logout exactly once.
   - Network error during refresh does NOT trigger force-logout.
3. Create `test/core/services/session_manager_test.dart` covering `saveSession`, `primeAccessTokenCache`, `getToken`, `isLoggedIn`, and `clearSession` (clears cached token, deletes storage keys, and does NOT lazily instantiate `JobSeekerProfileBloc`, `BookmarksBloc`, `CompanyRequestsBloc`, or `NotificationsBloc`).

- [ ] **Step 2: Run targeted tests to verify failures**

Run: `flutter test test/core/app_lifecycle_test.dart test/core/network/auth_interceptor_test.dart test/core/services/session_manager_test.dart`
Expected: FAIL (`sl<AppBloc>().isClosed` is `true` on unmount; new interceptor/session tests fail).

- [ ] **Step 3: Update `lib/core/di/core_di.dart` and `lib/app.dart`**

- In `lib/core/di/core_di.dart`:
  - Add `dispose: (service) => service.dispose()` to `InternetConnectionService`.
  - Add `dispose: (bloc) => bloc.close()` to `AppBloc`.
- In `lib/app.dart`:
  - Convert `MyApp` to a `StatefulWidget` whose `initState()` caches `late final AppBloc _appBloc = sl<AppBloc>();` and triggers `unawaited(_appBloc.loadSettings());`.
  - Replace `BlocProvider<AppBloc>(create: ...)` with `BlocProvider<AppBloc>.value(value: _appBloc)`.

- [ ] **Step 4: Add optional test seams to `AuthInterceptor` only if needed for clean unit tests**

Keep default constructor `AuthInterceptor(this._bareDio)` fully backwards compatible. Optional named callbacks: `readAccessToken`, `readRefreshToken`, `writeAccessToken`, `writeRefreshToken`, `onForceLogout`.

- [ ] **Step 5: Run targeted tests**

Run: `flutter test test/core/app_lifecycle_test.dart test/core/network/auth_interceptor_test.dart test/core/services/session_manager_test.dart`
Expected: PASS

- [ ] **Step 6: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`.

---

### Task 4: Fix `AppUpgradeAlert` Theme Clobbering, Add `authHeaders` to Media Widgets, and Guard `FloatingBottomNavBar` & `CustomBackButton` (Findings #4, #5, #20a, #20b)

**Files:**
- Modify: `lib/core/widgets/layout/app_upgrade_alert.dart`
- Modify: `lib/core/widgets/media/cached_avatar.dart`
- Modify: `lib/core/widgets/media/video_thumbnail_preview.dart`
- Modify: `lib/features/company/presentation/candidate_detail/widgets/candidate_video_card.dart`
- Modify: `lib/core/widgets/layout/floating_bottom_nav_bar.dart`
- Modify: `lib/core/widgets/buttons/custom_back_button.dart`
- Modify: `test/core/widgets/core_widgets_test.dart`

**Interfaces:**
- Consumes: `authHeaders(String url)`, `SessionManager.cachedAccessToken`, `SessionManager.getUserType()`, `NamedRoutes`.
- Produces:
  - `VideoThumbnailPreview` without unused `videoUrl` parameter (check all callers first — currently only `candidate_video_card.dart`).

- [ ] **Step 1: Write failing widget tests in `test/core/widgets/core_widgets_test.dart`**

Add tests asserting:
1. `AppUpgradeAlert` preserves `AppTheme.light.dialogTheme` and `AppTheme.light.textButtonTheme` for its descendant widget.
2. `CachedAvatar` passes `authHeaders(imageUrl)` into `CachedNetworkImage.httpHeaders`.
3. `VideoThumbnailPreview` passes `authHeaders(thumbnailUrl)` into `CachedNetworkImage.httpHeaders`.
4. `FloatingBottomNavBar(currentIndex: 0, onTap: (_) {}, items: const [])` renders without throwing division-by-zero / `UnsupportedError`.

- [ ] **Step 2: Run targeted tests to verify they fail**

Run: `flutter test test/core/widgets/core_widgets_test.dart`
Expected: FAIL

- [ ] **Step 3: Apply the minimal edits**

- `app_upgrade_alert.dart`: remove the outer `Theme(data: Theme.of(context).copyWith(...))` wrapper so `AppTheme.light` is never overridden below `MaterialApp.builder`.
- `cached_avatar.dart`: add `httpHeaders: authHeaders(trimmedUrl),` to `CachedNetworkImage`.
- `video_thumbnail_preview.dart`: add `httpHeaders: authHeaders(trimmedThumb),` to `CachedNetworkImage`, and remove the unused `videoUrl` field/parameter; update its caller in `lib/features/company/presentation/candidate_detail/widgets/candidate_video_card.dart`.
- `floating_bottom_nav_bar.dart`: add `if (items.isEmpty) return const SizedBox.shrink();` at the top of `build()`.
- `custom_back_button.dart`: when `!Go.canPop` and `onPressed == null`, if `SessionManager.cachedAccessToken` is non-empty, resolve `SessionManager.getUserType()` and navigate to `NamedRoutes.companyMain` (when `'employer'`) or `NamedRoutes.jobSeekerMain`; otherwise navigate to `NamedRoutes.userTypeSelection`.

- [ ] **Step 4: Run targeted tests**

Run: `flutter test test/core/widgets/core_widgets_test.dart test/core/responsive/responsive_layout_test.dart`
Expected: PASS

- [ ] **Step 5: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`.

---

### Task 5: Harden Media & Lifecycle Pipelines (Findings #6, #7, #15a, #15b, #19)

**Files:**
- Modify: `lib/core/utils/document_filter_helper.dart`
- Modify: `lib/core/widgets/media/crop_image_modal.dart`
- Modify: `lib/core/widgets/media/video_preview_modal.dart`
- Modify: `lib/core/widgets/connectivity/internet_restore_listener.dart`
- Modify: `lib/core/services/media_compression_service.dart`
- Modify: `test/core/utils/document_filter_helper_test.dart`
- Modify: `test/core/services/media_compression_service_test.dart`
- Create: `test/core/widgets/media_modals_test.dart`

**Interfaces:**
- Consumes: `Directory.systemTemp`, `img.bakeOrientation`, `Timer`.
- Produces: Safe temp output paths, error-safe `CropImageModal`, leak-free `VideoPreviewModal` seek timer & scrub reset, idempotent `InternetRestoreListener`, non-bloating JPEG compression.

- [ ] **Step 1: Write failing tests**

- In `test/core/utils/document_filter_helper_test.dart`:
  - Process a 1×1 PNG -> returns `inputPath` safely without dividing by zero or producing NaN.
  - Process a file in a directory containing a dot with no filename extension (e.g. `dir.with.dot/scan_no_ext`) -> writes enhanced file under `Directory.systemTemp`, never overwrites `inputPath`.
- In `test/core/widgets/media_modals_test.dart`:
  - Opening `CropImageModal` with a non-existent file pops cleanly with `null` instead of spinning forever.
  - Disposing `VideoPreviewModal` leaves no pending timers.
- In `test/core/services/media_compression_service_test.dart`:
  - Small already-compressed JPEG within 1920px returns the original `File` when re-encoding would be larger.

- [ ] **Step 2: Run targeted tests to verify they fail**

Run: `flutter test test/core/utils/document_filter_helper_test.dart test/core/services/media_compression_service_test.dart test/core/widgets/media_modals_test.dart`
Expected: FAIL

- [ ] **Step 3: Implement minimal fixes**

- `document_filter_helper.dart`: call `img.bakeOrientation(decoded)`, guard `if (width <= 1 || height <= 1) return inputPath;`, write output to `${Directory.systemTemp.path}${Platform.pathSeparator}${DateTime.now().microsecondsSinceEpoch}_${baseNameWithoutExt}_enhanced.jpg`.
- `crop_image_modal.dart`: wrap `widget.imageFile.readAsBytes()` in `try/on Object catch (_)` and pop `null` when `mounted`; guard `if (!mounted) return;` in `onCropped`.
- `video_preview_modal.dart`: replace `Future.delayed(const Duration(milliseconds: 700), ...)` with `Timer? _seekFeedbackTimer` cancelled on each seek and in `dispose()`; change `_onScrubEnd` to use `.whenComplete(...)` so `_isDragging` resets even on error.
- `internet_restore_listener.dart`: cancel any existing `_internetRestoreSubscription` before calling `.listen(...)`.
- `media_compression_service.dart`: return `file` directly when input is `.jpg`/`.jpeg`, no resize/orientation transform was needed, and `jpegBytes.length >= bytes.length`.

- [ ] **Step 4: Run targeted tests**

Run: `flutter test test/core/utils/document_filter_helper_test.dart test/core/services/media_compression_service_test.dart test/core/widgets/media_modals_test.dart`
Expected: PASS

- [ ] **Step 5: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`.

---

### Task 6: Fix `Validators`, Tune `InternetConnectionService` Idle Polling, and Clean Up `AppTheme` & `CacheStorage` (Findings #9, #14, #16, #20c)

**Files:**
- Modify: `lib/core/utils/validators.dart`
- Modify: `lib/core/services/internet_connection_service.dart`
- Modify: `lib/core/theme/app_theme.dart`
- Modify: `lib/core/services/cache_service.dart`
- Modify: `test/core/utils/validators_test.dart`
- Modify: `test/core/services/internet_connection_service_test.dart`
- Modify: `test/core/services/cache_service_test.dart`
- Modify: `test/core/theme/app_theme_test.dart`

**Interfaces:**
- Consumes: Existing `Validators`, `NetworkConfig`, `AppTheme`, `CacheStorage` APIs.
- Produces:
  - Digit-count phone validation in `Validators.validatePhone` + English fallback in `Validators.validatePassword` + removal of unused `validatePhoneOrNull`, `validateEmailOrNull`, `validateNote`, `validateDropDown`, `validateUrl`.
  - `NetworkConfig.pingIntervalSeconds = 30`, `results.every((r) => r == ConnectivityResult.none)`, `int? fastestLatency;`.
  - `abstract final class AppTheme` with `static final ThemeData light`.
  - `CacheStorage._sharedPreferences` (nullable, re-initializable) and `ArgumentError` on unsupported value types in `write()`.

- [ ] **Step 1: Write failing tests**

- `validators_test.dart`: `validatePhone('1-------')` returns non-null error; `validatePassword('')` returns English fallback message; keep tests for all live validators (`validateEmpty`, `validateName`, `validatePassword`, `validateEmail`, `validatePhone`, `validatePasswordConfirm`).
- `cache_service_test.dart`: calling `CacheStorage.init(...)` twice does not throw `LateInitializationError`; calling `CacheStorage.write('bad', Object())` throws `ArgumentError`.
- `app_theme_test.dart`: `expect(identical(AppTheme.light, AppTheme.light), isTrue)`.
- `internet_connection_service_test.dart`: `NetworkConfig.pingIntervalSeconds == 30`; connectivity event `[ConnectivityResult.wifi, ConnectivityResult.none]` is NOT treated as `noInterface`.

- [ ] **Step 2: Run targeted tests to verify they fail**

Run: `flutter test test/core/utils/validators_test.dart test/core/services/cache_service_test.dart test/core/theme/app_theme_test.dart test/core/services/internet_connection_service_test.dart`
Expected: FAIL

- [ ] **Step 3: Apply the minimal fixes across the 4 source files**

- `lib/core/utils/validators.dart`: check `val.replaceAll(RegExp(r'\D'), '').length < 8` in `validatePhone`; change `validatePassword` fallback to `'Password must be at least $minLength characters'`; remove unused `validateEmailOrNull`, `validatePhoneOrNull`, `validateNote`, `validateDropDown`, `validateUrl`.
- `lib/core/services/internet_connection_service.dart`: set `pingIntervalSeconds = 30`; replace `results.contains(ConnectivityResult.none)` with `results.every((r) => r == ConnectivityResult.none)` in `_listenToConnectivity` and `_performCheck`; replace `var fastestLatency = 1 << 62;` with `int? fastestLatency;`.
- `lib/core/theme/app_theme.dart`: change `class AppTheme` to `abstract final class AppTheme`, remove `BuildContext context = Go.navigatorKey.currentContext!;` and unused `navigator.dart` import, change `static ThemeData get light => ThemeData(...)` to `static final ThemeData light = ThemeData(...)`.
- `lib/core/services/cache_service.dart`: rename `_sharedPrefrences` to `_sharedPreferences`, change `static late final SharedPreferences` to `static SharedPreferences?`, and add `else { throw ArgumentError.value(value, 'value', 'Unsupported CacheStorage type: ${value.runtimeType}'); }` in `write()`.

- [ ] **Step 4: Run targeted tests**

Run: `flutter test test/core/utils/validators_test.dart test/core/services/cache_service_test.dart test/core/theme/app_theme_test.dart test/core/services/internet_connection_service_test.dart`
Expected: PASS

- [ ] **Step 5: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`.

---

### Task 7: Fix `CandidateModel` Round-Trip, Defensive `CountryModel` ID Parsing, and `Bookmarks` Local Cache Stubs (Findings #11, #12)

**Files:**
- Modify: `lib/shared/data/models/candidate_model.dart`
- Modify: `lib/shared/data/models/country_model.dart`
- Modify: `lib/features/bookmarks/data/datasources/bookmarks_local_data_source.dart`
- Modify: `lib/features/bookmarks/data/repositories/bookmarks_repository_impl.dart`
- Modify: `test/shared/data/models/shared_models_test.dart`
- Modify: `test/features/bookmarks/data/repositories/bookmarks_repository_impl_test.dart`

**Interfaces:**
- Consumes: `CandidateEntity`, `CountryEntity`.
- Produces:
  - Lossless `CandidateModel.fromJson(entity.toJson())` for `currentCountryFlag`, `videoThumbnailUrl`, `isContactRequested`, and `contactRequestStatus`.
  - Defensive `CountryModel.fromJson` for String or int `id`.
  - `BookmarksLocalDataSource.upsertOrRemoveBookmark(CandidateEntity candidate)`.

- [ ] **Step 1: Write failing tests**

- `test/shared/data/models/shared_models_test.dart`:
  - Round-trip `CandidateModel.fromJson(entity.toJson())` preserves `currentCountryFlag`, `videoThumbnailUrl`, `isContactRequested`, and `contactRequestStatus`.
  - `CountryModel.fromJson({'id': '42', 'name': 'Egypt'})` produces `id == 42`.
- `test/features/bookmarks/data/repositories/bookmarks_repository_impl_test.dart`:
  - `toggleBookmark` caches the server-returned `CandidateEntity` (name and profession intact) when `result.isSaved` is `true`, and removes it when `false`.

- [ ] **Step 2: Run targeted tests to verify they fail**

Run: `flutter test test/shared/data/models/shared_models_test.dart test/features/bookmarks/data/repositories/bookmarks_repository_impl_test.dart`
Expected: FAIL

- [ ] **Step 3: Apply minimal fixes**

- `candidate_model.dart`:
  - In `fromJson`: fall back to `json['current_country_flag']?.toString() ?? ''` when `countryFlag.isEmpty`; read `json['video_thumbnail_url']` / `json['videoThumbnailUrl']`.
  - In `toJson()`: include `'video_thumbnail_url': videoThumbnailUrl`, `'is_contact_requested': isContactRequested`, `'contact_request_status': contactRequestStatus`.
- `country_model.dart`: parse `id` via `json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? '0') ?? 0`.
- `bookmarks_local_data_source.dart` & `bookmarks_repository_impl.dart`: add `upsertOrRemoveBookmark(CandidateEntity candidate)` (removes by `candidate.id` if `!candidate.isSaved`, replaces or appends if `candidate.isSaved`) and call it with `result` in `BookmarksRepositoryImpl.toggleBookmark`.

- [ ] **Step 4: Run targeted tests**

Run: `flutter test test/shared/data/models/shared_models_test.dart test/features/bookmarks/data/repositories/bookmarks_repository_impl_test.dart`
Expected: PASS

- [ ] **Step 5: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`.

---

### Task 8: Consolidate Duplicate `RequestCancellation` into `lib/core/` and Remove UI Coupling from `AuthRepositoryImpl` (Finding #17)

**Files:**
- Create: `lib/core/network/request_cancellation.dart`
- Delete:
  - `lib/features/bookmarks/domain/entities/shared/request_cancellation.dart`
  - `lib/features/candidate_search/domain/entities/shared/request_cancellation.dart`
  - `lib/features/company/domain/entities/shared/request_cancellation.dart`
  - `lib/features/job_seeker/domain/entities/shared/request_cancellation.dart`
  - `lib/features/notifications/domain/entities/shared/request_cancellation.dart`
- Modify: all imports of those 5 files across `lib/` and `test/`
- Modify: `lib/features/auth/data/repositories/auth_repository_impl.dart`
- Modify: `lib/features/auth/presentation/shared/bloc/auth_bloc.dart`
- Modify: `test/features/auth/presentation/shared/bloc/auth_bloc_test.dart`

**Interfaces:**
- Consumes: Pure Dart (zero `dio`, zero `material_ui`).
- Produces:
  - Single canonical `final class RequestCancellation` in `package:m_kemet/core/network/request_cancellation.dart` with `isCancelled`, `reason`, `addListener`, `removeListener`, and `cancel([String? reason])`.
  - `AuthRepositoryImpl` returning `ServerException(403, '', null, responseData: {'local_role_mismatch': true, 'expected_user_type': expectedUserType.name})` with zero `Go.navigatorKey` or `S.maybeOf` imports.

- [ ] **Step 1: Create `lib/core/network/request_cancellation.dart`**

Use the fuller superset implementation from `job_seeker`/`candidate_search` (`final class RequestCancellation` with optional `reason` parameter on `cancel([String? reason])` and snapshot iteration).

- [ ] **Step 2: Update all imports across `lib/` and `test/` and delete the 5 feature copies**

Search for `domain/entities/shared/request_cancellation.dart` across `lib/` and `test/`, replace every import with `package:m_kemet/core/network/request_cancellation.dart`, and delete the 5 duplicate files.

- [ ] **Step 3: Check `tool/audit_*.ps1` scripts for domain-purity false positives**

Run `tool/audit_job_seeker.ps1 -ReportOnly` (and any other audit scripts referencing `request_cancellation` or `core/network`). If a regex flags `core/network/request_cancellation.dart`, narrow it to flag `package:dio` / `dio_client` rather than the pure-Dart cancellation handle.

- [ ] **Step 4: Remove `Go.navigatorKey` / `S.maybeOf` / Arabic fallback strings from `AuthRepositoryImpl`**

- In `lib/features/auth/data/repositories/auth_repository_impl.dart`: remove imports of `navigator.dart` and `l10n.dart`, delete `_getMismatchErrorMessage`, and return `ServerFailure(ServerException(403, '', null, responseData: {'local_role_mismatch': true, 'expected_user_type': expectedUserType.name}))`.
- In `lib/features/auth/presentation/shared/bloc/auth_bloc.dart`: in `_onLogin` and `_onOtpVerify` failure branches, check `ex.responseData?['local_role_mismatch'] == true` and emit `AuthFailure.roleMismatch(expectedType)` (falling back to `state.userType` / `expectedType`).
- Update/add a test in `test/features/auth/presentation/shared/bloc/auth_bloc_test.dart` verifying that `local_role_mismatch: true` emits `AuthFailure.roleMismatch(UserType.jobSeeker)`.

- [ ] **Step 5: Run task gate**

Run: `flutter analyze; flutter test; git status --short`
Expected: `No issues found!`, `All tests passed!`.

---

### Task 9: Delete Verified Dead Code & Unused Dependency (Finding #18)

**Files:**
- Delete:
  - `lib/core/network/network.dart`
  - `lib/core/theme/theme.dart`
  - `lib/core/widgets/widgets.dart`
  - `lib/core/extensions/text_style_extensions.dart`
  - `lib/core/widgets/layout/app_scaffold.dart`
- Modify:
  - `lib/core/theme/font_manager.dart`
  - `lib/core/bloc/app_state.dart` (+ regenerated `app_state.freezed.dart`)
  - `lib/core/widgets/inputs/default_text_field.dart`
  - `lib/core/widgets/layout/floating_bottom_nav_bar.dart`
  - `lib/core/widgets/feedback/network_error_widget.dart`
  - `lib/core/services/cache_service.dart`
  - `pubspec.yaml`
  - `test/core/responsive/responsive_layout_test.dart`
  - `test/features/job_seeker/presentation/company_detail/company_widgets_test.dart`

- [ ] **Step 1: Delete the 5 zero-caller files (after replacing `AppScaffold` in 2 test files)**

- Replace `AppScaffold` in `test/core/responsive/responsive_layout_test.dart` and `test/features/job_seeker/presentation/company_detail/company_widgets_test.dart` with plain `Scaffold` + `SafeArea` + `ResponsiveConstrainedBox`.
- Delete: `lib/core/network/network.dart`, `lib/core/theme/theme.dart`, `lib/core/widgets/widgets.dart`, `lib/core/extensions/text_style_extensions.dart`, `lib/core/widgets/layout/app_scaffold.dart`.

- [ ] **Step 2: Remove dead members and unused dependency**

- `lib/core/theme/font_manager.dart`: remove `getTextStyle()` and unused `material_ui` import.
- `lib/core/bloc/app_state.dart`: remove unused `themeMode` field.
- `lib/core/widgets/inputs/default_text_field.dart`: remove unused `validityNotifier`, `_validateInput`, `isOptional`, and unused `validators.dart` import.
- `lib/core/widgets/layout/floating_bottom_nav_bar.dart`: remove unused `isDarkTheme` field and dead dark-theme branches.
- `lib/core/widgets/feedback/network_error_widget.dart`: remove ignored `errorMessage` field and stale doc comment example.
- `lib/core/services/cache_service.dart`: remove unused `SecureStorage.deleteAll()`.
- `pubspec.yaml`: remove unused `json_serializable` from `dev_dependencies`.

- [ ] **Step 3: Regenerate Freezed code and refresh dependencies**

Run: `flutter pub get; dart run build_runner build --delete-conflicting-outputs`
Expected: Exits 0; `lib/core/bloc/app_state.freezed.dart` updated cleanly.

- [ ] **Step 4: Run final full verification gate**

Run: `flutter analyze; flutter test; flutter test test/core/bloc/bloc_selector_rebuild_test.dart test/core/responsive/responsive_layout_test.dart; git status --short`
Expected: `No issues found!`, `All tests passed!`, zero broken imports or unused references.
