# Premium UI/UX transformation plan — Kemet

Date: 2026-12-09  
Status: proposal. **No application code has been changed.** Implementation waits for a separate explicit approval.

Sources: `docs/UI_UX_SKILLS_AUDIT.md`, `docs/UI_UX_COMPREHENSIVE_AUDIT.md`.  
Skills during implementation: `ui-ux-pro-max` (Flutter stack), `design-system` (token layers only), `brand` (palette and voice). unslop is not installed; its useful rules are in section 4.

## 1. Design philosophy

Kemet is an Arabic-first hiring product for people completing a serious profile and for companies reading those people. The interface should feel like a staffed desk: quiet surfaces, one clear next step, type that is easy to read in Cairo, and navy used where a decision sits.

Every change has to do one of these:

- Make the primary action obvious.
- Make Arabic (and its English mirror) easier to read or hit.
- Remove a repeated card, shadow, or stray color that competes with the content.
- Fix a verified defect in the audit (V-01 through V-13, V-20, S-07, V-07).

What this is not: a new brand, a dark theme, a new navigation graph, or a component library copied from another app.

**Primary color lock:** `AppColors.darkNavy` stays `#073B62`. `ColorScheme.primary` stays that value. Sky `#9EC5F3` stays the single accent (selection, links, one highlight), not a background wash. Steel `#28527A` is for secondary text or the splash only if splash is not moved to navy; the plan moves splash to navy and keeps steel as a text/icon tone.

## 2. Design system

### Color

Primitive values stay in `lib/src/config/res/color_manager.dart`. No new hex values unless a contrast check fails.

| Role | Token | Value | Use |
| --- | --- | --- | --- |
| Primary | `darkNavy` | `#073B62` | Primary buttons, key titles, progress, unread dot |
| Primary press | `midnightNavy` | `#0F172A` | Pressed/snackbar surface already in the file |
| Secondary text / icons | `steelBlue` | `#28527A` | Supporting emphasis, not buttons |
| Accent | `skyBlue` | `#9EC5F3` | Focus ring only if contrast holds; otherwise focus is navy. Selected nav pill may use `softBlueBg` |
| Page | `pageBg` | `#F8FAFC` | Scaffold behind content |
| Surface | `whiteColor` | `#FFFFFF` | Sheets, fields, the one grouped form section |
| Subtle fill | `softBlueBg` / `chipBg` | existing | Icon wells and chips, not full-screen tints |
| Hairline | `borderGrey`, `dividerGrey` | existing | Cards that remain, row dividers |
| Body secondary | `greyColor` | `#6B7280` | Subtitles. Do not use `skyBlue` for body text on white |
| Success / warning / error | existing pairs | existing | Status only |

Light theme only. `FloatingBottomNavBar.isDarkTheme` stays unused. Do not add `darkTheme` in this program.

Delete or stop using misleading text styles `red` and `yellow` on `TextStyleEx` (audit V-02).

### Typography

Family: Cairo, already in `pubspec.yaml`. No second family. No new font package.

Apply through `ThemeData.textTheme` in `lib/src/config/themes/app_theme.dart` and keep `getTextStyle()` as a thin wrapper so call sites can move gradually.

| Style | Size / weight | Line height | Use |
| --- | --- | --- | --- |
| Display | 32 / 700 | 1.25 | Splash wordmark only |
| Headline | 28 / 700 | 1.3 | Auth and user-type titles |
| Title | 20 / 700 | 1.35 | Screen titles, person names |
| Body | 16 / 400 | 1.5 | Paragraphs, field values |
| Body strong | 16 / 600 | 1.45 | List primary line |
| Label | 13 / 600 | 1.3 | Field labels, chips, nav |
| Caption | 12 / 400 | 1.35 | Meta, timestamps |

Do not use sizes below 12 for anything except a badge count. Do not use weight 900 for UI chrome.

### Spacing

Keep `AppPadding` / `AppMargin` but **new work only uses** 4, 8, 12, 16, 24, 32. Screen horizontal inset is owned by `AppScaffold` (audit V-10): 16 on phones, 24 on tablet, 32 on expanded. Child screens do not add another full-bleed horizontal padding. Section gap 24. Control gap 12. Label-to-field 8.

### Radius

| Role | Value | Replaces |
| --- | --- | --- |
| Control (button, field, chip) | 8 | `r16` buttons, raw 25 |
| Grouped surface | 12 | mixed card radii |
| Sheet top | 20 | theme `r32` |
| Pill | 999 | avatars, selected nav item |

### Components

- **Button:** `CustomButton`. Navy fill, white label 16/700, height 48, elevation 0, radius 8. Disabled: `borderGrey` background, `greyColor` label. Loading: existing `AppProgressIndicator`. Secondary: transparent, navy label, no border. Destructive text: `errorRed`.
- **Field:** `DefaultTextField` on the theme decoration. Fill `whiteColor` on `pageBg`, 1 px `borderGrey`, focus 1.5 px `darkNavy`, error 1.5 px `errorRed` including `focusedErrorBorder` (V-01). Phone and OTP: LTR field, ambient label (V-05).
- **Nav:** `FloatingBottomNavBar` shows icon and label for every item. Bar is white, 1 px `borderGrey`, no shadow. Selected item: `softBlueBg` pill and navy icon/text. Unselected: `greyColor`. Minimum height 44. Labels ellipsize only after a shorter arb string exists; do not hide labels.
- **App bar:** do not revive `CustomAppBar`. `CustomBackButton` with `matchTextDirection: true` (V-03).
- **List row:** new layout inside existing card widgets where possible, not a new package. No shadow. Divider `dividerGrey`. The row is the button.
- **Status:** `StatusBadge` plus the existing semantic pairs. One treatment for pending, approved, rejected.
- **Sheet / dialog:** top radius 20, `pageBg`, no tint. Titles start-aligned except short confirms, which may stay centered.
- **Empty / error:** `EmptyState` and `NetworkErrorWidget`. Flat fills. Retry is a navy button.
- **Loading:** existing shimmers reshaped to the row they stand in for. Spinners are `darkNavy`.

Do not force the video player, the document scanner, or the OTP boxes into the list-row shape.

## 3. Anti-slop rules

These apply to every phase. They adapt the brief in `prompt.md` and the credit-worthy parts of unslop (quiet chrome, one color moment, no glow), without installing that skill.

1. No `BackdropFilter` or frosted panels.
2. No new gradients. Existing scrims on video and offline screens become flat colors unless the video control needs a short bottom fade to keep the timestamp readable.
3. No card around a single row that is already in a list. A surface is for a group or for media.
4. No icon, badge, or illustration that does not identify an action or a status.
5. Radius only from the table in section 2.
6. Cairo only. No mixed font “for a premium look.”
7. No `BoxShadow` except a modal sheet if a border is not enough to separate it from the page. The floating nav does not get one.
8. Motion only for route transition (already in the router), tab pill (already 250 ms), and button loading. No looping decorative animation beyond the current splash mark.
9. Spacing only from the scale in section 2.
10. Do not restyle Kemet to look like a named consumer app. References are for hierarchy, not for cloning layout.

One navy moment per screen: the primary button, or the person’s name, or the status mark. Not all three at full strength.

## 4. Screen direction

Problems cited as V- and S- IDs are defined in the comprehensive audit.

| Screen | Direction | Interactions | Responsive |
| --- | --- | --- | --- |
| Splash | Navy field, existing plane asset, one Cairo line. Drop steel full-bleed (S-01). | Keep the session timer and routing. | Centered, max 420 |
| Onboarding | Type-led pages, navy button, simple dots (S-02). | Keep `PageView` and cubit. | `formMaxWidth` |
| User type | Two selectable rows, not twin floating cards (S-04). Start-aligned subtitle. | Same cubit and `login` route. | Stack on phone; do not put the two choices side by side below 600 px |
| Login / register | Open form on `pageBg` (S-05, S-06). | Same validators, cubit, snackbars. Forgot-password stays hidden unless product reopens V-08. | `formMaxWidth` |
| OTP | Existing pin, tokenized error color (S-07). | Same timer and resend. | LTR pin row centered |
| Terms | Start-aligned reading column (S-08). | Same route. | `contentMaxWidth` 720 |
| Profile setup | Sections and a sticky primary action (S-09). Gauge becomes a bar. | Same cubit completion rules and upload APIs. | Single column even on tablet; width cap 720 |
| Job seeker main | Header plus rows; settings rows (S-10). | Same tab indices 0 and 1. | Phone column |
| Request status | One layout, three semantic tones (S-11). Failure uses `NetworkErrorWidget` (V-07). | Same routes home / resubmit. | 720 cap |
| My contact requests | Shared request row (S-12). | Same route. | Same as requests |
| Company search | Person rows, filter chips, no inner duplicate button (S-13). Two columns from 600 px up (V-13) by raising search content width. | Same cubit, paging, bookmarks. | 1 col phone, 2 col tablet |
| Company requests / profile / settings | Rows aligned with job seeker (S-14–S-16). | Same tabs 0–3. | Settings stay one column |
| Candidate detail | Header, definition list, one video, sticky contact action (S-17). | Same cubit and snackbars. | 720 cap; video full width of that cap |
| Saved | Same row as search (S-18). | Same detail navigation. | 2 col with search |
| Notifications | Unread dot, no card shadow, shared empty state (S-20). | Same cubit, undo, detail sheet. | One column |

## 5. Implementation phases

Do not start these until a separate approval. Each phase ends with `flutter analyze` and the existing test suite (`flutter test`). No new packages. Route names, cubit public methods, and repository calls stay.

### Phase A — Tokens and theme

- **Depends on:** nothing.
- **Files:** `lib/src/config/res/color_manager.dart` (comments and alias cleanup only; navy hex unchanged), `lib/src/config/res/text_style_extensions.dart` (remove or correct `red` / `yellow`), `lib/src/config/res/app_sizes.dart` (document the three radii; stop adding steps), `lib/src/config/themes/app_theme.dart` (text theme, input borders, sheet radius 20, button theme elevation 0).
- **Acceptance:** `ColorScheme.primary` is still `#073B62`. Error border is `errorRed`. Focused error border exists. `flutter analyze` clean for these files.
- **Risk:** `textTheme` changes can resize widgets that read `titleLarge`. `CustomButton` currently overrides size; check it in phase B before relying on the theme.
- **Regression:** golden-free; compare login and a form by running the app in Arabic and English.

### Phase B — Shared controls

- **Depends on:** A.
- **Files:** `lib/src/core/widgets/buttons/custom_button.dart`, `lib/src/core/widgets/buttons/custom_back_button.dart`, `lib/src/core/widgets/text_fields/default_text_field.dart`, `lib/src/core/widgets/text_fields/custom_pin_input.dart`, `lib/src/core/widgets/app_scaffold.dart`, `lib/src/core/widgets/floating_bottom_nav_bar.dart`, `lib/src/core/widgets/empty_state.dart`, `lib/src/core/widgets/network_error_widget.dart`, `lib/src/core/widgets/no_internet_screen.dart`, `lib/src/core/widgets/no_internet_banner.dart`, `lib/src/core/responsive/responsive.dart` (use the grid helper or delete it only if search in phase E replaces the need; prefer using it).
- **Out of phase:** do not edit feature screens yet, except a compile break caused by a signature change. Prefer not to change signatures.
- **Acceptance:** back icon sets `matchTextDirection: true`. Phone fields force LTR. Buttons have elevation 0. Nav shows every label. Scaffold is the only horizontal screen pad (feature files still have inner padding until their phase removes it).
- **Risk:** removing inner padding later without removing scaffold padding, or the reverse, clips content. Do scaffold first, then strip duplicate padding in the feature phase that touches that file.
- **Regression:** `test/responsive_layout_test.dart` if it asserts padding. Update the test expectation only when the token change is intentional.

### Phase C — Entry and auth

- **Depends on:** B.
- **Files:** `lib/src/features/splash/presentation/splash_screen.dart`, `lib/src/features/onboarding/presentation/view/onboarding_screen.dart`, `lib/src/features/onboarding/presentation/widgets/onboarding_page_item.dart`, `lib/src/features/onboarding/presentation/widgets/onboarding_dots_indicator.dart`, `lib/src/features/user_type_selection/presentation/view/user_type_selection_screen.dart`, `lib/src/features/user_type_selection/presentation/widgets/user_type_option_card.dart`, `lib/src/features/auth/presentation/view/login_screen.dart`, `lib/src/features/auth/presentation/view/register_screen.dart`, `lib/src/features/auth/presentation/view/otp_verification_screen.dart`, `lib/src/features/auth/presentation/view/terms_and_conditions_screen.dart`, `lib/src/features/auth/presentation/widgets/auth_header.dart`, `lib/src/features/auth/presentation/widgets/auth_role_badge.dart`, `lib/src/features/auth/presentation/widgets/auth_switch_prompt.dart`, `lib/src/features/auth/presentation/widgets/candidate_register_fields.dart`, country / gender / date sheets under `lib/src/features/auth/presentation/widgets/`.
- **Do not edit** `forgot_password_screen.dart` or `new_password_bottom_sheet.dart` unless the product reopens that flow (V-08).
- **Acceptance:** login and register use `AppColors.pageBg`. No duplicate horizontal padding. User-type choices are rows. Terms are start-aligned. Auth cubit calls unchanged.
- **Risk:** `LoginScreen` background and padding edits can overflow the keyboard. Verify with the software keyboard open in Arabic.

### Phase D — Job seeker

- **Depends on:** B. Can follow C in parallel only if scaffold padding rules are already merged.
- **Files:** `lib/src/features/job_seeker/presentation/view/job_seeker_main_screen.dart` (layout only), `job_seeker_profile_setup_screen.dart` (localized fallbacks V-06, section layout), `request_status_screen.dart` (error branch V-07), `my_contact_requests_screen.dart`, profile widgets under `presentation/widgets/profile/`, profile setup widgets under `presentation/widgets/profile_setup/`, request status widgets under `presentation/widgets/request_status/`, settings widgets under `presentation/widgets/settings/`, `presentation/widgets/tabs/job_seeker_profile_tab.dart`, `job_seeker_settings_tab.dart`.
- **Logic that must survive:** `JobSeekerProfileCubit` load/submit, document upload, the redirect when `isFormSubmitted` is false, session flags, resubmit navigation.
- **Acceptance:** failed status fetch shows `NetworkErrorWidget` and retry, never `PendingStatusCard`. Success and error snackbar fallbacks use `S.of(context)`. Experience strings are not hardcoded `سنوات` in the view. Continue button is disabled when the profile is incomplete, not only an early return.
- **Risk:** V-07 fix must not treat HTTP “pending” as an error. Only the `failure` fold changes. Upload progress UI must still show per-document state from the cubit.

### Phase E — Company, bookmarks, notifications

- **Depends on:** B. Row visual language should match phase D settings rows; if D is not done, define the row once in phase E and reuse it in D.
- **Files:** `lib/src/features/company/presentation/view/company_main_screen.dart` (padding and nav labels only), `candidate_detail_screen.dart`, `lib/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart`, `candidate_card.dart`, `candidate_search_bar.dart`, `candidate_active_filters_bar.dart`, `candidate_filter_bottom_sheet.dart`, `filter_option_chip.dart`, `lib/src/features/company/presentation/widgets/tabs/requests_tab.dart`, `profile_tab.dart`, `settings_tab.dart`, `widgets/requests/company_contact_request_card.dart`, `widgets/profile/company_profile_header_card.dart`, `company_profile_details_card.dart`, `widgets/candidate_detail/*`, `lib/src/features/bookmarks/presentation/view/saved_candidates_screen.dart`, `lib/src/features/notifications/presentation/view/notifications_screen.dart`, `notification_card.dart`, `notifications_empty_card.dart`, `notification_detail_bottom_sheet.dart`, `notification_bell_button.dart`.
- **Data string:** `lib/src/features/company/data/models/candidate_model.dart` line 109 (`سنوات`). Prefer formatting in the widget with `S.of(context)` so the model stays a number. If the model must keep a string, add an English path. Do not change JSON keys.
- **Acceptance:** search row tap still opens `candidateDetail` with `CandidateEntity`. Bookmark and contact-request cubit calls unchanged. Tablet width shows two candidate columns; phone shows one. Notification undo still restores the item.
- **Risk:** replacing the inner button on `CandidateCard` can drop the only tap target if the parent `InkWell` is missing. The parent must own the tap. Two-column layout must not break the load-more scroll listener.

### Phase F — States, motion, and both locales

- **Depends on:** C, D, E.
- **Files:** remaining hardcoded Arabic in the files above; shimmer widgets in `lib/src/core/widgets/shimmer/` so placeholders match rows; `lib/src/core/widgets/confirm_action_bottom_sheet.dart` radius only.
- **Acceptance:** see section 6. `flutter analyze` and `flutter test` pass. No `pubspec.yaml` dependency changes.
- **Risk:** shimmer geometry that does not match the row causes a jump. Match heights.

Suggested order if one person implements: A → B → C → D → E → F. Do not batch all feature files into one change.

## 6. Acceptance for the whole program

- `AppColors.darkNavy` is still `#073B62` and is still `ColorScheme.primary`.
- No new package in `pubspec.yaml`.
- Named route strings unchanged. Cubit method names used by screens unchanged.
- V-01, V-03, V-05, V-06 (profile setup and candidate years), V-07, V-09, V-10, V-12 are addressed or explicitly deferred in the final report.
- V-08 stays deferred unless product asks to show forgot-password.
- Arabic RTL and English LTR checked on a narrow phone and a width ≥ 600 for: user type, login, profile setup, both bottom navs, search, candidate detail, notifications, request status error.
- Keyboard open on login does not overflow.
- Empty search, failed search, notification empty, and offline banner still appear.
- Disabled primary button is visually distinct and does not submit.
- No new gradient, glass, or card-per-row pattern introduced.

## 7. Risks to leave recorded

| Risk | Mitigation |
| --- | --- |
| Visual pass breaks a form validator or upload | Do not edit `lib/src/features/**/data`, `domain`, or cubit logic except the experience-years display string |
| Double-padding regression | One padding owner; check 320 px width |
| RTL back chevron forgotten on shimmer | Same icon helper as `CustomBackButton` |
| Status failure mistaken for pending | Widget test or a manual note in the final report with the failure fold |
| Tablet two-column breaks paging | Keep the existing scroll controller; only change the sliver/grid child |
| Scope creep into dark mode or new dependencies | Forbidden in this plan |

## 8. What will feel different

The navy and Cairo stay recognizable. Screens stop being a stack of identical white cards. Lists read as lists. Forms show errors in red and phones stay LTR inside Arabic pages. The company search uses the width of a tablet. A failed application-status load no longer looks like “pending.”

That is the premium change: hierarchy and correctness, not a new costume.
