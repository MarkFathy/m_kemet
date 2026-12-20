# Candidate Search Scroll Performance Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Eliminate scroll jank and frame drops on the employer Candidate Search screen (`CandidateSearchTab`) by removing per-card GPU clipping/opacity layers, stopping per-scroll-frame BLoC event spam, bypassing `Skeletonizer` when loaded, and isolating background tabs and the floating nav bar.

**Architecture:** Three focused, independent optimizations along the scroll hot path: (1) lightweight card rendering with zero `Clip.antiAlias`/`ClipOval`/fade layers and const typography, (2) guarded pagination, `cacheExtent` tuning, `ValueKey` identity, and `Skeletonizer` bypass in `CandidateSearchTab`, and (3) batched bookmark sync plus offstage `TickerMode`/lazy tab mounting in `CompanyMainScreen` and `RepaintBoundary` isolation on `FloatingBottomNavBar`.

**Tech Stack:** Flutter, `material_ui`, `flutter_bloc`, `freezed`, `cached_network_image`, `skeletonizer`, `flutter_test`, `bloc_test`, `mocktail`.

**Spec:** Codebase audit of user-reported heavy scrolling on `CandidateSearchTab` (`البحث عن المرشحين`).

## Global Constraints

- Preserve existing visual appearance, RTL layout, Cairo typography, and tap/ripple behavior on `CandidateCard`, `CandidateSearchTab`, and `FloatingBottomNavBar`.
- Keep all existing tests passing (`flutter test`) and zero new analyzer issues (`flutter analyze`).
- Do not add new third-party dependencies.
- Keep `memCacheWidth`/`memCacheHeight`/`maxWidthDiskCache`/`maxHeightDiskCache` at `156` on candidate avatars.
- Keep `BouncingScrollPhysics` and pull-to-refresh behavior intact.

## Review Focus

- **Scrolling past the bottom when `hasMore == false` or `isLoadingMore == true`:** must dispatch zero `LoadMoreRequested` events (pinned in Task 2 test).
- **Empty or broken avatar URLs on candidate cards:** must render the circular person fallback icon without `ClipOval` or layout shift (pinned in Task 1 test).
- **Bookmark sync when no candidate's saved state changed:** must emit zero new `CandidateSearchState`s so the `SliverList` does not rebuild (pinned in Task 3 test).
- **Hidden scroll-to-top button when `offset <= 300`:** must ignore pointer events so cards underneath remain tappable (pinned in Task 2 test).
- **Switching tabs in `CompanyMainScreen`:** must lazily mount tabs 1–3 on first visit, preserve their state once visited, and disable `TickerMode` on inactive tabs (pinned in Task 3 test).

---

## File Structure

- Modify: `lib/src/core/widgets/display/info_chip.dart` — remove `Theme.of(context)` lookup and non-const spacing in hot-path chip.
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_card.dart` — remove `Clip.antiAlias` from `Material`, add `borderRadius` to `InkWell`, use `static const TextStyle`.
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_card_header.dart` — replace `ClipOval` + fade animations with circular `DecorationImage` + `Duration.zero` fades, hoist `RegExp`, use `static const TextStyle`.
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_card_info_chips.dart` — cache `S.of(context)` once per build.
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart` — guard `_onScroll()`, bypass `Skeletonizer.sliver` when `!isLoading`, set `cacheExtent: 800`, key cards with `ValueKey(candidate.id)`, isolate scroll-to-top button with `RepaintBoundary` + `IgnorePointer` + static `child`.
- Modify: `lib/src/features/candidate_search/presentation/bloc/candidate_search_event.dart` (+ regenerated `.freezed.dart`) — add `CandidateSearchEvent.bookmarksSynced(Set<String> bookmarkedIds)`.
- Modify: `lib/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart` — handle `BookmarksSynced` in a single emission (no-op if nothing changed).
- Modify: `lib/src/features/company/presentation/view/company_main_screen.dart` — dispatch single `bookmarksSynced` event, wrap offstage tabs in `TickerMode` + lazy-mount on first visit.
- Modify: `lib/src/core/widgets/layout/floating_bottom_nav_bar.dart` — wrap root in `RepaintBoundary`.
- Create: `test/features/candidate_search/candidate_card_test.dart`
- Create: `test/features/candidate_search/candidate_search_tab_test.dart`
- Modify: `test/features/candidate_search/candidate_search_bloc_test.dart`
- Create: `test/features/company/company_main_screen_tabs_test.dart`

---

### Task 1: Lightweight Candidate Card Rendering (No GPU Clipping, No Fade Layers, Const Styles)

**Files:**
- Modify: `lib/src/core/widgets/display/info_chip.dart:17-56`
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_card.dart:11-71`
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_card_header.dart:13-172`
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_card_info_chips.dart:7-49`
- Test: `test/features/candidate_search/candidate_card_test.dart`

**Interfaces:**
- Consumes: `CandidateEntity` (`lib/src/features/company/domain/entities/candidate_entity.dart`).
- Produces: `CandidateCard`, `CandidateCardHeader`, `CandidateCardInfoChips`, `InfoChip` (unchanged public constructors).

- [ ] **Step 1: Write the failing widget tests in `test/features/candidate_search/candidate_card_test.dart`**

```dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  locale: const Locale('ar'),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  testWidgets(
    'CandidateCard uses Clip.none on Material and renders no ClipOval',
    (tester) async {
      const candidate = CandidateEntity(
        id: '1',
        name: 'ماجد هاني',
        profession: 'نقاش',
        experienceYears: '5',
        currentCountry: 'مصر',
        currentCountryFlag: '🇪🇬',
        targetCountries: 'السعودية',
        isValidPassport: true,
        isVerified: true,
        photoUrl: 'https://example.com/avatar.jpg',
      );

      await tester.pumpWidget(
        _wrap(
          CandidateCard(
            candidate: candidate,
            onViewProfile: () {},
            onToggleSave: () {},
          ),
        ),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(CandidateCard),
          matching: find.byType(Material),
        ).first,
      );
      expect(material.clipBehavior, Clip.none);
      expect(find.byType(ClipOval), findsNothing);

      final image = tester.widget<CachedNetworkImage>(
        find.byType(CachedNetworkImage),
      );
      expect(image.fadeInDuration, Duration.zero);
      expect(image.fadeOutDuration, Duration.zero);
      expect(image.placeholderFadeInDuration, Duration.zero);
      expect(image.memCacheWidth, 156);
      expect(image.memCacheHeight, 156);
    },
  );

  testWidgets(
    'CandidateCard renders circular person fallback when photoUrl is empty',
    (tester) async {
      const candidate = CandidateEntity(
        id: '2',
        name: 'أحمد علي',
        profession: 'كهربائي',
        photoUrl: '',
      );

      await tester.pumpWidget(
        _wrap(
          CandidateCard(
            candidate: candidate,
            onViewProfile: () {},
            onToggleSave: () {},
          ),
        ),
      );

      expect(find.byType(CachedNetworkImage), findsNothing);
      expect(find.byType(ClipOval), findsNothing);
      expect(find.byIcon(Icons.person_rounded), findsOneWidget);
    },
  );
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/candidate_search/candidate_card_test.dart`
Expected: FAIL (`clipBehavior` is `Clip.antiAlias`, `ClipOval` is found, `fadeInDuration` is `500ms`).

- [ ] **Step 3: Optimize `InfoChip` in `lib/src/core/widgets/display/info_chip.dart`**

Replace `4.szW` with `const SizedBox(width: 4)` and replace `Theme.of(context).textTheme.bodySmall?.copyWith(...)` with a direct `TextStyle(fontFamily: FontManager.fontFamilyCairo, color: textColor, fontWeight: FontWeight.w500, fontSize: 11, height: 1.35)` so `InfoChip` registers zero `Theme.of(context)` InheritedWidget dependencies.

- [ ] **Step 4: Optimize `CandidateCard` in `lib/src/features/candidate_search/presentation/widgets/candidate_card.dart`**

Remove `clipBehavior: Clip.antiAlias` from `Material` (leaving default `Clip.none`), add `borderRadius: BorderRadius.circular(12)` on `InkWell` (using a `static const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(12));`), replace `getTextStyle().darkNavy.w600.s13` with a `static const TextStyle _footerTextStyle`, and replace `.szH`/`.szW` with `const SizedBox(...)`.

- [ ] **Step 5: Optimize `CandidateCardHeader` in `lib/src/features/candidate_search/presentation/widgets/candidate_card_header.dart`**

1. Hoist `static final RegExp _numericExperiencePattern = RegExp(r'^\d+([.,]\d+)?$');`.
2. Add `static const TextStyle` constants for name (`s16`, `w600`, `darkNavy`), verified badge (`s11`, `w600`, `successGreen`), profession (`s13`, `w600`, `steelBlue`), and experience (`s12`, `w400`, `greyColor`).
3. Replace `ClipOval` + `Container` around the avatar with `SizedBox(width: 52, height: 52, child: ...)` using a `static const Widget _avatarFallback = DecoratedBox(decoration: BoxDecoration(color: AppColors.softBlueBg, shape: BoxShape.circle), child: Center(child: Icon(Icons.person_rounded, size: 28, color: AppColors.darkNavy)));`.
4. On `CachedNetworkImage`, set `fadeInDuration: Duration.zero`, `fadeOutDuration: Duration.zero`, `placeholderFadeInDuration: Duration.zero`, keep `memCacheWidth/Height` and `maxWidth/HeightDiskCache` at `156`, and supply `imageBuilder: (context, imageProvider) => DecoratedBox(decoration: BoxDecoration(shape: BoxShape.circle, image: DecorationImage(image: imageProvider, fit: BoxFit.cover)))` with `placeholder: (_, _) => _avatarFallback` and `errorWidget: (_, _, _) => _avatarFallback`.

- [ ] **Step 6: Cache `S.of(context)` in `lib/src/features/candidate_search/presentation/widgets/candidate_card_info_chips.dart`**

Read `final s = S.of(context);` once at the top of `build` and reuse `s` for all chip labels.

- [ ] **Step 7: Run tests and analyzer to verify Task 1 passes**

Run: `flutter test test/features/candidate_search/candidate_card_test.dart`
Expected: PASS (2 tests).
Run: `flutter analyze lib/src/core/widgets/display/info_chip.dart lib/src/features/candidate_search/presentation/widgets/candidate_card.dart lib/src/features/candidate_search/presentation/widgets/candidate_card_header.dart lib/src/features/candidate_search/presentation/widgets/candidate_card_info_chips.dart`
Expected: `No issues found!`

- [ ] **Step 8: Commit**

```bash
git add lib/src/core/widgets/display/info_chip.dart lib/src/features/candidate_search/presentation/widgets/candidate_card.dart lib/src/features/candidate_search/presentation/widgets/candidate_card_header.dart lib/src/features/candidate_search/presentation/widgets/candidate_card_info_chips.dart test/features/candidate_search/candidate_card_test.dart
git commit -m "perf(candidate-search): remove card clipping, fade layers, and per-build allocations"
```

---

### Task 2: Guard Scroll Listener, Bypass Skeletonizer When Loaded, Tune `CustomScrollView`

**Files:**
- Modify: `lib/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart:56-314`
- Test: `test/features/candidate_search/candidate_search_tab_test.dart`

**Interfaces:**
- Consumes: `CandidateCard` (Task 1), `CandidateSearchBloc`, `CandidateSearchState`, `CandidateSearchEvent`.
- Produces: `CandidateSearchTab` (unchanged public constructor).

- [ ] **Step 1: Write the failing widget tests in `test/features/candidate_search/candidate_search_tab_test.dart`**

Test all four behaviors:
1. When `status == CandidateSearchStatus.success`, `Skeletonizer` is **not** present in the widget tree (`find.byType(Skeletonizer)` finds nothing), `CustomScrollView.cacheExtent == 800`, and each `CandidateCard` has `ValueKey<String>(candidate.id)`.
2. When `status == CandidateSearchStatus.loading`, `Skeletonizer` **is** present (`findsOneWidget`).
3. Scrolling to the bottom when `hasMore == false` (or `isLoadingMore == true`) dispatches **zero** `CandidateSearchEvent.loadMoreRequested()` events to `CandidateSearchBloc`.
4. When scroll offset is `0` (`<= 300`), the scroll-to-top button is wrapped in `IgnorePointer(ignoring: true)` and `RepaintBoundary`.

Use `MockBloc` (via `mocktail` mocking `CandidateSearchBloc`, `BookmarksBloc`, and `NotificationsBloc` registered in `sl` or mocked cleanly in `setUp`/`tearDown` with `sl.pushNewScope()` / `sl.popScope()`).

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/candidate_search/candidate_search_tab_test.dart`
Expected: FAIL (`Skeletonizer` found when `status == success`, `cacheExtent` is `null`, `loadMoreRequested` dispatched when `hasMore == false`, no `IgnorePointer` on scroll-to-top button).

- [ ] **Step 3: Update `CandidateSearchTab` in `lib/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart`**

1. In `_onScroll()`:
   ```dart
   if (_isBottom) {
     final bloc = context.read<CandidateSearchBloc>();
     final state = bloc.state;
     if (!state.isLoadingMore &&
         state.hasMore &&
         state.status != CandidateSearchStatus.loading) {
       bloc.add(const CandidateSearchEvent.loadMoreRequested());
     }
   }
   ```
2. On `CustomScrollView`, set `cacheExtent: 800`.
3. In `_buildSearchResults()`, build `final sliverList = SliverList(...)` and return `isLoading ? Skeletonizer.sliver(enabled: true, child: sliverList) : sliverList;`.
4. In `_buildCard(CandidateEntity candidate)`, pass `key: ValueKey<String>(candidate.id)` to `CandidateCard`.
5. In `_buildScrollToTopButton()`, move the static circular navy `Container` + `Icon` into `ValueListenableBuilder.child`, wrap the positioned widget in `RepaintBoundary` and `IgnorePointer(ignoring: !show)`.

- [ ] **Step 4: Run tests and analyzer to verify Task 2 passes**

Run: `flutter test test/features/candidate_search/candidate_search_tab_test.dart`
Expected: PASS (4 tests).
Run: `flutter analyze lib/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart`
Expected: `No issues found!`

- [ ] **Step 5: Commit**

```bash
git add lib/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart test/features/candidate_search/candidate_search_tab_test.dart
git commit -m "perf(candidate-search): guard scroll pagination, bypass Skeletonizer, and tune CustomScrollView"
```

---

### Task 3: Batch Bookmark Sync, Isolate Offstage Tabs, and Add `RepaintBoundary` to `FloatingBottomNavBar`

**Files:**
- Modify: `lib/src/features/candidate_search/presentation/bloc/candidate_search_event.dart:25-32`
- Regenerate: `lib/src/features/candidate_search/presentation/bloc/candidate_search_event.freezed.dart`
- Modify: `lib/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart:31-38,334-351`
- Modify: `lib/src/features/company/presentation/view/company_main_screen.dart:37-165`
- Modify: `lib/src/core/widgets/layout/floating_bottom_nav_bar.dart:59-72`
- Modify: `test/features/candidate_search/candidate_search_bloc_test.dart`
- Create: `test/features/company/company_main_screen_tabs_test.dart`

**Interfaces:**
- Produces:
  - `const factory CandidateSearchEvent.bookmarksSynced(Set<String> bookmarkedIds) = BookmarksSynced;` in `candidate_search_event.dart`.
  - `_onBookmarksSynced(BookmarksSynced event, Emitter<CandidateSearchState> emit)` in `CandidateSearchBloc`.
- Consumes: `BookmarksState.bookmarkedIds` (`Set<String>`), `CandidateSearchBloc`.

- [ ] **Step 1: Add `BookmarksSynced` event to `candidate_search_event.dart` and run code generation**

Add:
```dart
const factory CandidateSearchEvent.bookmarksSynced(
  Set<String> bookmarkedIds,
) = BookmarksSynced;
```
Run: `dart run build_runner build --delete-conflicting-outputs`
Expected: `candidate_search_event.freezed.dart` updated with zero errors.

- [ ] **Step 2: Write failing BLoC tests in `test/features/candidate_search/candidate_search_bloc_test.dart`**

Add two `blocTest` cases:
1. `'bookmarksSynced updates all mismatched candidates in a single emission'` — seed state with candidates `[id: '1' (isSaved: false), id: '2' (isSaved: true), id: '3' (isSaved: false)]`, dispatch `CandidateSearchEvent.bookmarksSynced({'1', '3'})`, expect **exactly 1** emitted state where `'1'` and `'3'` have `isSaved: true` and `'2'` has `isSaved: false`.
2. `'bookmarksSynced emits nothing when saved states already match'` — seed state with `[id: '1' (isSaved: true), id: '2' (isSaved: false)]`, dispatch `CandidateSearchEvent.bookmarksSynced({'1'})`, expect `[]` (zero emissions).

- [ ] **Step 3: Write failing widget tests in `test/features/company/company_main_screen_tabs_test.dart`**

Test:
1. `FloatingBottomNavBar` has a `RepaintBoundary` wrapping its root content.
2. When `CompanyMainScreen` mounts at tab `0`, offstage tabs 1–3 are wrapped in `TickerMode(enabled: false)` and do not eagerly build `RequestsTab`, `ProfileTab`, or `SettingsTab` until selected; tapping tab `1` mounts `RequestsTab` with `TickerMode(enabled: true)` and disables `TickerMode` on tab `0`.

- [ ] **Step 4: Run tests to verify they fail**

Run: `flutter test test/features/candidate_search/candidate_search_bloc_test.dart test/features/company/company_main_screen_tabs_test.dart`
Expected: FAIL (`BookmarksSynced` unhandled in bloc; `FloatingBottomNavBar` lacks `RepaintBoundary`; offstage tabs mounted eagerly without `TickerMode`).

- [ ] **Step 5: Implement `BookmarksSynced` handler in `lib/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart`**

Register `on<BookmarksSynced>(_onBookmarksSynced);` in constructor. In `_onBookmarksSynced`:
```dart
void _onBookmarksSynced(
  BookmarksSynced event,
  Emitter<CandidateSearchState> emit,
) {
  if (isClosed) return;
  var changed = false;
  final updated = <CandidateEntity>[
    for (final c in state.candidates)
      if (c.isSaved != event.bookmarkedIds.contains(c.id))
        (() {
          changed = true;
          return c.copyWith(isSaved: !c.isSaved);
        })()
      else
        c,
  ];
  if (!changed) return;
  emit(state.copyWith(candidates: updated));
}
```
(Avoid IIFE if cleaner — a simple `for` loop with `final updated = <CandidateEntity>[]` is even more idiomatic.)

- [ ] **Step 6: Update `CompanyMainScreen` and `FloatingBottomNavBar`**

1. In `lib/src/features/company/presentation/view/company_main_screen.dart`:
   - In the `BookmarksBloc` sync `BlocListener`, add `listenWhen: (previous, current) => !identical(previous.bookmarkedIds, current.bookmarkedIds)` and replace the `for` loop with a single `context.read<CandidateSearchBloc>().add(CandidateSearchEvent.bookmarksSynced(bookmarksState.bookmarkedIds));`.
   - Add `final Set<int> _visitedTabs = <int>{0};` on `_CompanyMainScreenState`. In `onTap: (index) => setState(() { _currentIndex = index; _visitedTabs.add(index); })`.
   - Wrap each `IndexedStack` child `i` in `TickerMode(enabled: _currentIndex == i, child: _visitedTabs.contains(i) ? tab : const SizedBox.shrink())`.
2. In `lib/src/core/widgets/layout/floating_bottom_nav_bar.dart`:
   - Wrap the returned `Align` widget in `RepaintBoundary(child: Align(...))`.

- [ ] **Step 7: Run full test suite and analyzer**

Run: `flutter test`
Expected: All tests PASS.
Run: `flutter analyze`
Expected: `No issues found!`

- [ ] **Step 8: Commit**

```bash
git add lib/src/features/candidate_search/presentation/bloc/candidate_search_event.dart lib/src/features/candidate_search/presentation/bloc/candidate_search_event.freezed.dart lib/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart lib/src/features/company/presentation/view/company_main_screen.dart lib/src/core/widgets/layout/floating_bottom_nav_bar.dart test/features/candidate_search/candidate_search_bloc_test.dart test/features/company/company_main_screen_tabs_test.dart
git commit -m "perf(company): batch bookmark sync, isolate offstage tabs, and repaint-bound nav bar"
```
