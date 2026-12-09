# Comprehensive UI/UX audit — Kemet

Date: 2026-12-09  
Method: source inspection of every `NamedRoutes` entry, the widget it builds, and the children those screens compose. No Dart files were changed. **No emulator or device screenshots were taken.** Findings marked **Verified** are visible in code. Findings marked **Recommendation** are design judgments. Findings marked **Unverified visually** need an Arabic and English run before implementation is signed off.

Severity: Critical / High / Medium / Low.  
Priority matches severity unless noted.

Brand lock used throughout: primary is `AppColors.darkNavy` `#073B62` (`ThemeData.primaryColor` and `ColorScheme.primary` in `lib/src/config/themes/app_theme.dart`). Accent is `AppColors.skyBlue` `#9EC5F3`. Do not replace either.

Locale: `MaterialApp` uses `state.locale` with `S.delegate` (`lib/app.dart`). `pubspec.yaml` sets `main_locale: ar`. Both `intl_ar.arb` and `intl_en.arb` exist. Direction follows the active locale. There is no `darkTheme`.

---

## 1. Route coverage

Every enum value in `lib/src/core/navigation/named_routes.dart` has a `switch` arm in `lib/src/core/navigation/route_generator.dart`. None were audited from the route name alone.

| Route | Screen class | File | How a user reaches it | Audit status |
| --- | --- | --- | --- | --- |
| `/` splash | `SplashScreen` | `lib/src/features/splash/presentation/splash_screen.dart` | `initialRoute` | Read |
| `/onboarding` | `OnboardingScreen` | `lib/src/features/onboarding/presentation/view/onboarding_screen.dart` | Splash when onboarding is incomplete | Read |
| `/userTypeSelection` | `UserTypeSelectionScreen` | `lib/src/features/user_type_selection/presentation/view/user_type_selection_screen.dart` | Splash after onboarding, logout | Read |
| `/login` | `LoginScreen` | `lib/src/features/auth/presentation/view/login_screen.dart` | User-type continue; 401 interceptor | Read |
| `/register` | `RegisterScreen` | `lib/src/features/auth/presentation/view/register_screen.dart` | Login “sign up” | Read |
| `/otpVerification` | `OtpVerificationScreen` | `lib/src/features/auth/presentation/view/otp_verification_screen.dart` | Register success; forgot-password screen | Read (entry from forgot-password is dead; see V-08) |
| `/forgotPassword` | `ForgotPasswordScreen` | `lib/src/features/auth/presentation/view/forgot_password_screen.dart` | **No live caller.** The only `Go.toNamed` is commented out in `login_screen.dart` | Read; **unreachable from UI** |
| `/termsAndConditions` | `TermsAndConditionsScreen` | `lib/src/features/auth/presentation/view/terms_and_conditions_screen.dart` | `TermsAndPrivacyRow` | Read |
| `/jobSeekerProfileSetup` | `JobSeekerProfileSetupScreen` | `lib/src/features/job_seeker/presentation/view/job_seeker_profile_setup_screen.dart` | Session routing, rejected status, incomplete profile | Read |
| `/jobSeekerMain` | `JobSeekerMainScreen` | `lib/src/features/job_seeker/presentation/view/job_seeker_main_screen.dart` | Login / splash / request status | Read, including both tabs |
| `/requestStatus` | `RequestStatusScreen` | `lib/src/features/job_seeker/presentation/view/request_status_screen.dart` | Settings tile; after profile submit | Read, including three status cards |
| `/companyMain` | `CompanyMainScreen` | `lib/src/features/company/presentation/view/company_main_screen.dart` | Employer login / splash | Read, including four tabs |
| `/candidateDetail` | `CandidateDetailScreen` | `lib/src/features/company/presentation/view/candidate_detail_screen.dart` | Search card, requests tab, saved list. Wrong argument type builds `undefineRoute` | Read |
| `/savedCandidates` | `SavedCandidatesScreen` | `lib/src/features/bookmarks/presentation/view/saved_candidates_screen.dart` | Company settings | Read |
| `/notifications` | `NotificationsScreen` | `lib/src/features/notifications/presentation/view/notifications_screen.dart` | Bell; notification service | Read |
| `/myContactRequests` | `MyContactRequestsScreen` | `lib/src/features/job_seeker/presentation/view/my_contact_requests_screen.dart` | Notification detail; notification service | Read |

Unknown routes and `candidateDetail` without a `CandidateEntity` render `RouterGenerator.undefineRoute`: a bare `Scaffold` with the English string `No route defined` (`route_generator.dart` lines 171–173). Not localized. Not a product screen.

`CustomAppBar` (`lib/src/core/widgets/custom_app_bar.dart`) is **never constructed** outside its own file. It is audited as dead UI, not as a live screen.

Shared shell used by almost every screen: `AppScaffold`, `ConnectivityWrapper` / `NoInternetBanner`, `CustomButton`, `DefaultTextField`, `CustomBackButton`, `FloatingBottomNavBar` (both mains), `EmptyState`, `CustomSnackBar`, `ConfirmActionBottomSheet`.

Responsive helper: `lib/src/core/responsive/responsive.dart`. `AppScaffold` applies `scaffoldHorizontalPadding` and caps body width at `contentMaxWidth` (720) unless a screen overrides it (login and register use `formMaxWidth` 540). `gridColumnsForWidth` is **never called**.

---

## 2. Cross-cutting verified defects

### V-01 — Error and focus share the same border

- **Where:** `AppTheme.light` `inputDecorationTheme` in `lib/src/config/themes/app_theme.dart` lines 91–101. `focusedBorder` and `errorBorder` are both `AppColors.skyBlue` width 2. There is no `focusedErrorBorder`.
- **Type:** Verified.
- **Severity / priority:** High.
- **User impact:** A failed phone or password field looks like a focused field. Arabic and English users cannot see the error state by color.
- **Why it hurts:** Forms are the first task in login, register, and profile setup. Error color already exists (`errorRed` `#DC2626`).
- **Improvement:** `errorBorder` and `focusedErrorBorder` use `errorRed`. Focus stays `darkNavy` or a darker steel, not the pale sky tint. Sky `#9EC5F3` on white is a weak focus ring.

### V-02 — Semantic text-style names point at the wrong colors

- **Where:** `lib/src/config/res/text_style_extensions.dart` lines 47–52. `yellow` / `yellowColor` resolve to `skyBlue`. `red` / `redColor` resolve to `steelBlue`.
- **Type:** Verified.
- **Severity:** High if any call site uses `.red` expecting an error. Medium as a landmine.
- **User impact:** Future error text can render as navy-blue and look like body copy.
- **Improvement:** Delete the aliases or map them to `errorRed` / `warningAmber`. Do not keep “red” as steel.

### V-03 — Back icons do not follow RTL

- **Where:** `CustomBackButton` (`lib/src/core/widgets/buttons/custom_back_button.dart` lines 29–33) uses `Icons.arrow_back_ios_new_rounded` with no `matchTextDirection`. Same icon in `forgot_password_screen.dart` line 157 (`arrow_back_rounded`) and the unused `CustomAppBar` line 52. `candidate_profile_shimmer.dart` line 62 repeats the back glyph inside a loading placeholder.
- **Type:** Verified in code. **Unverified visually** on a device, but Flutter `Icon` does not mirror unless asked.
- **Severity:** High for Arabic (primary locale).
- **User impact:** In RTL the “back” affordance still points left, which is forward in Arabic.
- **Improvement:** `Icon(..., matchTextDirection: true)` or `BackButton` / `Icons.arrow_back` with mirroring. One widget, used everywhere including the shimmer.

### V-04 — Unused app bar paints navy on navy

- **Where:** `CustomAppBar` lines 45–52: circle `color: context.colors.primary` (`darkNavy`) and icon `color: context.colors.onSurface` (`darkNavy` in `ColorScheme.light`).
- **Type:** Verified contrast failure in the widget. **Not on a live route** (no call sites).
- **Severity:** Low until someone uses it; High if it is revived as-is.
- **Improvement:** Do not revive this widget. Standardize on `CustomBackButton` with white icon only when the surface is navy.

### V-05 — Phone fields inherit RTL

- **Where:** `DefaultTextField` (`lib/src/core/widgets/text_fields/default_text_field.dart` lines 202–218). `isPhone` sets a numeric keyboard and digit filter. It does not set `textDirection: TextDirection.ltr`. Login, register, and any other phone field use this widget.
- **Type:** Verified omission. Caret and alignment behavior in Arabic is **unverified visually**.
- **Severity:** High.
- **User impact:** Phone numbers are LTR data. In an Arabic form the caret and digit order often fight the paragraph direction.
- **Contrast:** `CustomPinInput` (`custom_pin_input.dart` lines 93–95) already wraps OTP in `Directionality(textDirection: TextDirection.ltr)`. That is the correct pattern. Passwords can stay ambient; digits should not.
- **Improvement:** When `isPhone` is true, force LTR on the field only, keep the label in the ambient direction.

### V-06 — Arabic strings baked into logic that runs in both locales

- **Where:**
  - `job_seeker_profile_setup_screen.dart` line 181: experience text suffixed with `سنوات`.
  - Same file lines 272 and 278: Arabic fallbacks for success and error snackbars even though `generated/l10n.dart` already has those messages (around the `profileSubmitSuccess` / save-error getters).
  - `professional_data_section.dart` lines 164–166: experience options are bilingual inside one string (`من سنة إلى 5 سنوات (1 - 5 years)`).
  - `company/data/models/candidate_model.dart` line 109: `'$expVal سنوات'` shown to companies.
- **Type:** Verified.
- **Severity:** High for English; the Arabic experience suffix is also wrong when the API value is already a phrase.
- **User impact:** An English session still sees Arabic years and, if the API omits a message, Arabic snackbars.
- **Improvement:** `S.of(context)` (or a localized domain string) for every user-visible fallback. Experience options come from the API or from separate arb entries, not a mixed string.

### V-07 — Profile-status failure looks like “pending”

- **Where:** `RequestStatusScreen._fetchProfileStatus` (`request_status_screen.dart` lines 56–60). On failure it only clears `_isLoading`. `_currentStatus` stays at the initial value, which defaults to `pending` (line 28 and the route default). The builder then shows `PendingStatusCard` (lines 140–143 and `_buildStatusCardContent`).
- **Type:** Verified control-flow bug with a UX consequence.
- **Severity:** Critical.
- **User impact:** A network or server failure tells the job seeker their application is under review.
- **Improvement:** A distinct error branch that uses `NetworkErrorWidget` (already used on profile setup) and a retry that calls `_fetchProfileStatus`. Do not change the status enum stored by the API.

### V-08 — Forgot-password screen exists and cannot be opened

- **Where:** `login_screen.dart` lines 191–205, the forgot-password button is inside a block comment. No other `NamedRoutes.forgotPassword` navigation exists. `ForgotPasswordScreen` and `NewPasswordBottomSheet` are implemented. OTP from **register** is still reachable (`register_screen.dart` line 198).
- **Type:** Verified reachability gap.
- **Severity:** High if password reset is a supported product flow. Medium if the client intentionally hid it (the comment says “client request”).
- **User impact:** Users who forget a password have no path. The screen can drift visually because nothing exercises it.
- **Improvement:** Product decision, not a silent restyle. Either restore a text button on login or document the screen as parked and exclude it from the visual pass. This audit does not restore it.

### V-09 — Bottom navigation hides labels until the tab is selected

- **Where:** `FloatingBottomNavBar` (`floating_bottom_nav_bar.dart` lines 105–116). Unselected items are an icon only. The selected label is `maxLines: 1` with ellipsis. Company shell passes four items, including `S.navSearchCandidates` = `البحث عن عمالة` / `Search Candidates` (`intl_ar.arb` / `intl_en.arb` line 182). Selected flex is 2, others flex 1.
- **Type:** Verified structure. Whether the Arabic selected label ellipsizes on a 360-wide phone is **unverified visually**.
- **Severity:** High (discoverability), Medium (overflow risk).
- **User impact:** Four company destinations are not named until tapped. Icon-only `person_search`, `assignment`, `business`, and `settings` are easy to confuse. Job seeker has only two tabs, so the harm is smaller there.
- **Improvement:** Persistent short labels under icons, or a bar that is not a floating pill fighting four Arabic words. Keep the widget; change its information, not the tab indices or route names.

### V-10 — Horizontal padding is applied twice

- **Where:** `AppScaffold` (`app_scaffold.dart` lines 41 and 57–60) pads the body by 8–32 px from `Responsive.scaffoldHorizontalPadding`. Screens then add their own inset, for example login `AppPadding.pW20` (line 115), search tab `pW12` (`candidate_search_tab.dart` lines 92–94), request status `pW12`.
- **Type:** Verified.
- **Severity:** Medium. On `compactPhone` (<360) the sum is enough to squeeze forms and candidate cards.
- **User impact:** Controls feel narrower than the tokens suggest. Tablet width is capped at 720 and then padded again, so the app stays a phone column in the middle of a tablet (**recommendation** to allow search to use the width; see V-13).
- **Improvement:** One owner of screen padding. `AppScaffold` padding for chrome; screens stop adding a second full inset. Content width tokens stay.

### V-11 — Login and register ignore the page token

- **Where:** `login_screen.dart` line 111 and the matching register scaffold use `Color(0xFFF7F9FC)`. The token is `AppColors.pageBg` `#F8FAFC` (`color_manager.dart` line 16). `DefaultTextField` label and value styles hardcode `Color(0xFF073B62)` (lines 193–194 and 220–221), which happens to equal `darkNavy`.
- **Type:** Verified drift. The hex match to navy is accidental consistency, not a token.
- **Severity:** Low for the 1-step background difference. Medium for hardcoded colors that will miss a future tonal change.
- **Improvement:** `AppColors.pageBg` and `AppColors.darkNavy` only.

### V-12 — Primary buttons carry a shadow the rest of the system also copies

- **Where:** `CustomButton` (`custom_button.dart` lines 44–47): `elevation: 3`, `shadowColor` equal to the fill, radius `AppCircular.r16`, label size 19. Disabled state is the same color at alpha 0.5 (line 44), so disabled navy is a washed blue, not a neutral.
- **Type:** Verified.
- **Severity:** Medium.
- **User impact:** Every primary action floats. Combined with card shadows (section 4) the UI has no quiet layer.
- **Improvement:** Elevation 0, navy fill, white label, 48–52 px height, radius 8. Disabled: `borderGrey` fill and `greyColor` label, still meeting a 44 px target. Loading spinner stays.

### V-13 — Tablet columns exist only as an unused function

- **Where:** `Responsive.gridColumnsForWidth` (`responsive.dart` lines 55–62) returns 2 or 3 above 600 px. Call-site search finds the definition only. `CandidateSearchTab` is a single `Column` of `CandidateCard`s inside a 720 px cap.
- **Type:** Verified unused API. The visual result on a tablet is **unverified** (no screenshot) but follows from the constraints.
- **Severity:** Medium.
- **User impact:** Company search, the main employer task, does not use width.
- **Improvement:** At `tablet` and `expanded`, a two-column candidate list inside a wider content max. One column on phones. Do not invent a third decorative column.

### V-20 — Radius scale is not a system

- **Where:** `AppCircular` in `lib/src/config/res/app_sizes.dart` lines 179–197 defines `r2` through `r48`, including `r15` and `r29`. Sheets use `r32` (`app_theme.dart` lines 53–57). Inputs use `r12`. Buttons use `r16`. The floating bar uses a raw `28` (`floating_bottom_nav_bar.dart` line 52). `CustomAppBar` uses a raw `25`.
- **Type:** Verified.
- **Severity:** Medium (consistency), not a functional bug.
- **Improvement:** Three roles only: 8 controls, 12 grouped surfaces, 20 sheet tops. Avatars and the selected nav pill may be full pills. Delete one-off steps when call sites are updated.

---

## 3. Arabic and English behavior

What is already in good shape:

- `CrossAxisAlignment.start` and `AlignmentDirectional.centerStart` appear on auth columns (`auth_header.dart` line 21, `login_screen.dart` line 121) and the language switcher (`user_type_selection_screen.dart` lines 55–57). `start` follows RTL.
- `TextAlign.end` on the profile gauge and qualifications is direction-aware (end is left in Arabic, right in English). That is correct if the intent is “trailing.”
- No `TextAlign.left` / `TextAlign.right` usages were found under `lib/`.
- OTP is forced LTR (V-05 contrast).
- `FloatingBottomNavBar` horizontal margin is symmetric (`left: 16, right: 16`), so it does not stick to one side.
- Both arb files carry the same keys for the strings sampled (`loginTitle`, `userTypeSubtitle`, `navSearchCandidates`).

What is not in good shape:

- V-03 back affordance, V-05 phone direction, V-06 hardcoded Arabic, V-09 label truncation risk.
- `userTypeSubtitle` in Arabic is one long sentence (`intl_ar.arb` line 21) centered in `UserTypeSelectionScreen` (lines 62–67) with no `maxLines` guard. English is also long. **Unverified visually** whether it overflows a 320 px width; the widget is a wrapping `Text`, so it should wrap, but the measure of the screen becomes a paragraph before the choice.
- Profile setup mixes Arabic punctuation (`،`) in `job_seeker_profile_setup_screen.dart` lines 189–190 with comma-joined country names (line 202). English users see Arabic list separators.
- Gradient and shadow widgets that do exist (`no_internet_banner.dart`, `network_error_widget.dart`, `no_internet_screen.dart`, `video_thumbnail_preview.dart`) are functional scrims, not decorative glass. No `BackdropFilter` exists. The README’s “glass” nav is not what `FloatingBottomNavBar` draws (solid white or navy, blur-free shadow).

**Unverified visually (must be checked before calling the redesign done):**

- 320, 360, 390, and 840 px widths.
- Arabic RTL and English LTR on login, register, both shells, profile setup, candidate detail, and notifications.
- Long employer name, long candidate name, four-tab nav label, empty search, error search, and disabled primary button.

---

## 4. Repeated surface pattern (verified structure, design judgment)

`BoxShadow` is applied on the candidate card, notification card, all three request-status cards, profile hero and details, company profile header and details, settings tiles, upload cards, user-type card, contact-request card, and the floating nav (grep count: one or more shadows in each of those files). The usual recipe is white fill, `borderGrey` 1 px stroke, soft black shadow, large radius.

That is not glassmorphism and not a random gradient. It is one card repeated for identity, documents, settings rows, and list items. The repetition is the generic look: every task has the same weight, so hierarchy collapses.

**Recommendation, priority High:** keep a bordered surface for a true group (a form section, a video, a status outcome). Render lists and settings as rows on `pageBg` with a divider, not a shadow card per row. One navy moment per screen (title, primary button, or a single status mark), not a sky wash on every icon tile.

---

## 5. Screen-by-screen

Each screen lists the widgets it actually builds. States are included where the code branches.

### Splash — `SplashScreen`

Widgets: `AppScaffold`, `Assets.pngs.plane`, `flutter_animate`, centered title. Background `AppColors.steelBlue` (line 71), not navy. Timer is 3 seconds then `offAllNamed` (lines 35–58). No loading failure UI; onboarding read failure is swallowed (`catch (_)`) and treated as not completed.

- **Recommendation S-01, Medium:** Splash should be navy `#073B62` with the mark in white or sky used once. Steel as a full-bleed field introduces a second “primary.” Keep the plane asset if it is the brand mark; do not add a gradient behind it.
- Loading: the whole screen is a fixed wait. There is no progress. Acceptable for a splash. Do not add a decorative loop beyond the existing short animation.

### Onboarding — `OnboardingScreen` + `OnboardingPageItem` + `OnboardingDotsIndicator`

`PageView` of pages from `OnboardingCubit`, dots, `CustomButton`. Empty page list shows `AppScaffold` with `AppProgressIndicator` (file lines 59–61). Completion jumps to user type.

- **Recommendation S-02, Medium:** One statement per page, Cairo 28/700 for the title, 16/400 grey for the body, navy button. Dots: navy for current, `borderGrey` for the rest. No extra illustration chrome.
- RTL: `PageView` follows `Directionality`, so the swipe direction flips. **Unverified visually.**

### User type — `UserTypeSelectionScreen` + `UserTypeOptionCard`

`LanguageSwitcherButton`, centered subtitle, two `UserTypeOptionCard`s, `CustomButton`. Selected state is a local cubit. Cards use `Color(0xFFD0E8FF)` icon wells (screen line 76) plus a shadow in the card widget.

- **Verified S-03, Low:** icon well is not `softBlueBg` `#EFF6FF`. Another stray blue.
- **Recommendation S-04, High:** This is the product fork. Two full-width choices, not two identical floating cards. Selected row: 2 px navy border, no shadow. Unselected: 1 px `borderGrey`. Title in navy, description in grey, one icon. The long subtitle becomes a single line of instruction or moves under the title at 16 px, start-aligned, so Arabic does not center a paragraph.

### Login — `LoginScreen` / `_LoginView`

`CustomBackButton`, `AuthRoleBadge`, `AuthHeader`, two `DefaultTextField`s (phone, password), `CustomButton`, `AuthSwitchPrompt`. Email field and forgot-password are commented out. Error: `CustomSnackBar.showError`. Success: session route. Button `isLoading` covers submit and profile check (line 212).

- Inherits V-01, V-05, V-08, V-10, V-11, V-12.
- **Recommendation S-05, High:** Auth is a form, not a card stack. Start-aligned Cairo title 28/700, subtitle 15/400 with the existing 1.5 line height (`auth_header.dart` lines 27–35). Fields full width, labels above (already the structure). One navy button. Role badge is a text label, not a pill with an icon. No hero illustration.

### Register — `RegisterScreen`

Same chrome as login, plus name, phone, `CandidateRegisterFields` (country, date of birth, gender bottom sheets) for job seekers, password, `TermsAndPrivacyRow`. Employer skips candidate fields. OTP on success. Snackbar errors. Loading on the button.

- Same field defects as login.
- **Recommendation S-06, Medium:** Group “account” and “personal” with a 13 px navy section label and 8 px gap, not a card around each group. Sheets (`country_selection_bottom_sheet.dart`, `date_picker_bottom_sheet.dart`, `gender_selection_bottom_sheet.dart`) inherit the theme’s 32 px top radius; bring them to 20 when the sheet theme changes.

### OTP — `OtpVerificationScreen` + `CustomPinInput` + `OtpTimerResendSection`

Reachable from register. Pin component already handles default, focused, submitted, and error themes (`custom_pin_input.dart` lines 77–91). Error pin uses `Colors.red` and a red shadow instead of `AppColors.errorRed`.

- **Verified S-07, Low:** raw `Colors.red` bypasses the token. Same hue family as `errorRed`, so impact is consistency, not a wrong message.
- **Recommendation:** Keep LTR pins. Error state: `errorRed` border, no glow. Resend is a text button in navy, disabled in `greyColor` while the timer runs (confirm the timer widget in implementation; do not invent a new timer).

### Forgot password — `ForgotPasswordScreen` + `NewPasswordBottomSheet`

Implemented: back icon, fields, route to OTP, sheet that returns to login. **Unreachable** (V-08). If the flow stays parked, do not restyle it ahead of live screens. If it is restored, it should match login exactly.

### Terms — `TermsAndConditionsScreen`

Scrollable legal text, back control, centered blocks (textAlign center at line 108).

- **Recommendation S-08, Medium:** Legal text is start-aligned, 16/400, line height ~1.6. Centered Arabic paragraphs are harder to read. No card around the document.

### Job seeker profile setup — `JobSeekerProfileSetupScreen`

Composes `ProfileCompletionGaugeCard`, `ProfessionalDataSection`, `DocumentsUploadSection`, `IdentityDocumentTypeSelector`, `IntroVideoUploadCard`, `ImportantInfoNoticeCard` (imported via the documents section), `NetworkErrorWidget`, `AppProgressIndicator`.

States in the builder (from line 287): full-screen progress while lookups or profile load; `NetworkErrorWidget` on fetch failure; form otherwise. Submit success snackbar then `requestStatus`. Submit failure snackbar. Continue is a no-op when incomplete or uploads are in progress (`_onContinuePressed` lines 210–212) — **verified:** a disabled-looking press can do nothing without a field-level message if the button stays enabled. Confirm the button’s `onPressed: null` in the remainder of the build during implementation; the early return alone is a dead tap if the button is enabled.

- Inherits V-06.
- **Recommendation S-09, Critical for perceived quality:** This is the longest flow. Replace the stack of shadowed cards with numbered sections on `pageBg`: progress as a thin navy bar under the title (the gauge card can lose its shadow), professional fields as one group, documents as a list of rows with status text (empty / uploading / done / failed), video as one media well. The notice is a single sentence with a warning icon, not a card. Sticky bottom bar: one navy primary, disabled until the cubit’s completion rules pass.

### Job seeker main — `JobSeekerMainScreen`

`IndexedStack`: `JobSeekerProfileTab`, `JobSeekerSettingsTab`. `FloatingBottomNavBar` with two items. Profile tab: shimmer (`CandidateProfileShimmer`) while auth loads without a user; then `JobSeekerProfileHeader`, `JobSeekerHeroCard`, `JobSeekerDetailsCard`. Pull to refresh. If the loaded profile is not submitted, the listener redirects to setup (lines 87–92).

Settings tab: `JobSeekerLanguageTile`, `JobSeekerNotificationToggleTile`, `JobSeekerRequestStatusTile`, logout and delete via `ConfirmActionBottomSheet`, blocking `CircularProgressIndicator` dialog.

- **Recommendation S-10, High:** Profile header is the one rich moment (photo, name, profession). Details are rows, not a second card that repeats the header. Settings are `SettingActionTile` rows. The floating bar can stay for two items but loses the shadow (border only) and shows both labels always.

### Request status — `RequestStatusScreen`

Header row with `CustomBackButton` and ellipsized title (good for long Arabic). Loading: centered `CircularProgressIndicator`. Then `PendingStatusCard`, `ApprovedStatusCard`, or `RejectedStatusCard`, plus `ApplicationTimelineStep` inside those cards. Rejected card has its own resubmit action to profile setup. Other states show `CustomButton` “go home.”

- V-07 is the functional hole: failure renders pending.
- **Recommendation S-11, High:** One status layout, three tones. Pending: warning amber text on `warningBg`, no extra shadow. Approved: `successGreen` on `successBg`. Rejected: `errorRed` on `errorBg`, reason as body text, one navy resubmit button. Timeline is a vertical rule with 8 px dots, not a card per step.

### My contact requests — `MyContactRequestsScreen`

List / empty centered text (lines 131 and 138). Opened from a notification deep link.

- **Recommendation S-12, Medium:** Reuse the row pattern from company requests (`CompanyContactRequestCard` should become that row, shared). Empty: `EmptyState`, not a one-off centered column. Error and loading should match notifications (shimmer or progress, then retry). Implementation must read this file’s branches before editing; this audit confirmed the screen and the empty text alignment, not every status chip.

### Company main — `CompanyMainScreen`

Four-tab `IndexedStack`: `CandidateSearchTab`, `RequestsTab`, `ProfileTab`, `SettingsTab`. Same floating nav defect (V-09). Reconnect listeners refetch search, bookmarks, profile, and requests (behavior to preserve).

#### Search tab

`CandidateSearchBar`, `CandidateActiveFiltersBar`, `FilterOptionChip`, `CandidateFilterBottomSheet`, `CandidateCard`, `EmptyState`, `CandidateCardShimmer`, `NotificationBellButton`. Pull to refresh, infinite scroll, back-to-top.

- **Verified:** cards are the list unit (`candidate_card.dart`): avatar well, verified chip, bookmark, divider, chips, navy “view” button, shadow.
- **Recommendation S-13, Critical for the employer product:** A candidate row is the product. Photo, name, profession, one status (passport or verified), bookmark icon button, and the row itself is the hit target. Drop the inner navy button that duplicates the row tap. Filters are a single line of chips plus a “filter” text button that opens the existing sheet. Empty and failure stay `EmptyState` / error widget. Do not put each person in a floating card.

#### Requests tab — `RequestsTab` + `CompanyContactRequestCard`

List of request cards; can open candidate detail.

- **Recommendation S-14, High:** Same row language as search. Status is `StatusBadge` (already a shared widget) in semantic colors. No second shadow card.

#### Company profile — `ProfileTab` + `CompanyProfileHeaderCard` + `CompanyProfileDetailsCard`

Loading and empty text centered (`profile_tab.dart` line 40).

- **Recommendation S-15, Medium:** Same hierarchy as the job seeker profile: one header, then rows.

#### Company settings — `SettingsTab`

Saved candidates, language, notifications, logout, delete. Two shadows in this file.

- **Recommendation S-16, Medium:** Identical row spec to job seeker settings so the two roles feel like one product. Logout stays a confirm sheet. Destructive confirm stays `errorRed`.

### Candidate detail — `CandidateDetailScreen`

Requires `CandidateEntity`. `CandidateDetailCubit`, bookmark sync, snackbars for contact success and error. Body: back button, `CandidateDetailSummaryCard`, `CandidateQualificationsCard`, `CandidateVideoCard`, `CandidateDetailActionBar`. Loading uses shimmer. Scroll padding `pW12`.

- **Recommendation S-17, High:** Summary is the header (photo, name, profession, bookmark). Qualifications are a definition list. Video is the single media surface (16:9, navy play control). Action bar is one primary “request contact” and a secondary save if it is not already in the header. Sticky, elevation 0, top border `dividerGrey`. Preserve cubit methods and snackbar triggers.

### Saved candidates — `SavedCandidatesScreen`

List reusing candidate presentation; empty text centered (line 90); opens detail.

- **Recommendation S-18, Medium:** Same row as search. Empty state explains that bookmarks appear here, with a button back to search (existing route `companyMain`, no new route).

### Notifications — `NotificationsScreen`

`NotificationsCubit`, `NotificationCard`, `NotificationsEmptyCard`, `NotificationDetailBottomSheet`, delete-all `ConfirmActionBottomSheet`, undo snackbar (`midnightNavy` bar, `skyBlue` action label, lines 64–79). Mark-read on tap.

- **Verified S-19, Medium:** undo label color is `skyBlue` `#9EC5F3` on `midnightNavy`. Pale blue on navy is readable enough to keep as the **one** accent on that bar; do not also tint the card.
- **Recommendation S-20, High:** Notification rows: unread marked by a 6 px navy dot and weight 700, not a full card shadow. Empty card becomes `EmptyState`. Detail sheet: title, body, time, one action if the payload has a destination (`myContactRequests` already). Radius 20.

---

## 6. Shared components

| Widget | File | Live? | Notes |
| --- | --- | --- | --- |
| `AppScaffold` | `lib/src/core/widgets/app_scaffold.dart` | Yes | Double padding (V-10), width cap, connectivity banner |
| `CustomButton` | `lib/src/core/widgets/buttons/custom_button.dart` | Yes | Shadow, 19 px label (V-12) |
| `DefaultTextField` | `lib/src/core/widgets/text_fields/default_text_field.dart` | Yes | V-01 via theme, V-05, hardcoded navy |
| `CustomPinInput` | `lib/src/core/widgets/text_fields/custom_pin_input.dart` | Yes | LTR good; raw red (S-07) |
| `CustomBackButton` | `lib/src/core/widgets/buttons/custom_back_button.dart` | Yes | V-03 |
| `CustomAppBar` | `lib/src/core/widgets/custom_app_bar.dart` | **No call sites** | V-04 |
| `FloatingBottomNavBar` | `lib/src/core/widgets/floating_bottom_nav_bar.dart` | Yes | V-09; `isDarkTheme` unused by both mains |
| `EmptyState` | `lib/src/core/widgets/empty_state.dart` | Yes | Sound pattern; some screens still roll their own centered text |
| `NetworkErrorWidget` / `NoInternetScreen` / `NoInternetBanner` | `lib/src/core/widgets/` | Yes | Gradients here are scrims. Tone them down to flat `errorBg` / navy text in the visual pass. Behavior stays. |
| `StatusBadge`, `InfoChip`, `SettingActionTile` | `lib/src/core/widgets/` | Yes | Prefer these over new chips |
| `ConfirmActionBottomSheet` | `lib/src/core/widgets/confirm_action_bottom_sheet.dart` | Yes | Centered title is acceptable for a short confirm |
| Shimmers | `lib/src/core/widgets/shimmer/` | Yes | Keep structure; match the new row geometry so the shimmer is not a card the content is not |

`textTheme` is not fully defined in `AppTheme` (only `fontFamily: Cairo`). `CustomButton` falls through `context.textTheme.titleLarge` and then overrides size to 19. Most screens use `getTextStyle().wNNN.sNN`, which sets size and weight but not line height, except a few `copyWith(height: …)` sites. **Recommendation:** a small `TextTheme` (display 32, headline 28, title 20, body 16, label 13) with line heights, Cairo only. Retire ad-hoc `s11`, `s13`, `s15`, `s19`, `s26`, `s50` as new work lands. Do not add a second font.

---

## 7. States matrix

| Surface | Loading | Empty | Error | Success | Disabled |
| --- | --- | --- | --- | --- | --- |
| Splash | Fixed 3 s timer | n/a | Onboarding read failure is ignored | Navigates away | n/a |
| Onboarding | Spinner if pages empty | Treated as loading | Not a dedicated view | Completes to user type | n/a |
| Login / register | Button spinner | n/a | Snackbar; field border wrong color (V-01) | Navigation | Button alpha 0.5 (V-12) |
| OTP | Button / pin | n/a | Red pin border | Navigation | Resend timer (confirm in implementation) |
| Profile setup | Full-screen `AppProgressIndicator` | n/a | `NetworkErrorWidget` | Snackbar + status route; Arabic fallback (V-06) | Continue returns early (verify button enablement) |
| Profile tab | `CandidateProfileShimmer` | Missing user shows empty strings, not an empty state | Redirects to setup if form not submitted | Refresh | n/a |
| Request status | Center spinner | n/a | **Shows pending (V-07)** | Three status cards | n/a |
| Search | Card shimmer | `EmptyState` | Cubit failure path exists; visual not screenshotted | List | n/a |
| Notifications | Cubit load; confirm branches in the rest of the file | `NotificationsEmptyCard` | Snackbar on actions | Undo snackbar | n/a |
| Offline | `NoInternetBanner` via scaffold | n/a | `NoInternetScreen` / `NetworkErrorWidget` | Banner dismisses on reconnect | n/a |

---

## 8. What is not wrong

- Primary navy is already the theme primary. It does not need to be invented.
- Cairo is the correct Arabic-capable family and is already bundled at multiple weights.
- Semantic status colors exist and several status cards use them.
- Architecture (Cubit, GetIt, named routes, repositories) is not the source of the visual problems.
- Glassmorphism is not actually implemented. Do not add it.
- OTP LTR and directional `start` alignment show the right instinct; they are not applied everywhere.

## 9. Audit limits

This document did not render the app. Overflow, contrast ratios, and animation smoothness are **unverified visually** except where the widget properties make the defect certain (navy icon on navy fill, error border color equal to focus, failure path assigning no error UI, unreachable route, unused `CustomAppBar`, unused grid helper). A later implementation must run Arabic and English on a phone-width and a tablet-width surface before it is called done.
