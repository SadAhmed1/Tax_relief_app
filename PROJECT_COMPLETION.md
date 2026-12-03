# Project Completion Tracker

Last Updated: 2026-12-01 20:18 (+06)

## Architecture & Core Rules (`build/DESIGN_NOTES.md`)
- [x] Offline fonts bundled (`PlusJakartaSans`, `Manrope`, `Inter`, `PlayfairDisplay`) and `GoogleFonts` removed
- [x] Every Dart file in `lib/` <= 200 lines
- [ ] Zero `Image.network` usage (`lib/screens/home/components/tax_resources_section.dart` still uses `Image.network`)
- [ ] All navigation migrated to GetX (`lib/screens/help/help_screens.dart` still uses `Navigator.of`)
- [ ] All stateful screens migrated to `GetxController` (`12` `StatefulWidget` classes remain)

## Screen Groups Status (65 Registered Routes / 85 Figma Specs)
- [ ] **Onboarding & Auth (`01`–`09`)**: Partially matched; `SplashScreen` & `ForgotPasswordCodeScreen` still `StatefulWidget`; `WelcomeScreen` layout/order differs from Figma
- [ ] **Home, Notifications, No Internet (`10`–`14`)**: `HomeScreen` uses `Image.network` and 1 recent activity instead of 2; `NotificationsScreen` & `NotificationSettingsScreen` still `StatefulWidget`
- [~] **AI Chat (`15`–`28`)**: Visuals closely match Figma (`ai-disclaimer`, `ai-chat`, `new-chat`, `chat`, `chat-history`, `deduction-finder`); 5 files still `StatefulWidget`
- [ ] **Subscription (`29`–`34`)**: `TrialExpiredScreen` diverges completely from Figma; need full check of `29`–`34`
- [ ] **Tax Services (`35`–`43`)**: `NearbyOfficesScreen` diverges from Figma; `StateAgencySelectScreen` still `StatefulWidget`; need full check of `35`–`43`
- [ ] **Documents & PDF Editor (`44`–`56`)**: `PdfEditorScreen`, `UploadDocumentScreen`, `RenameDocumentScreen` diverge from Figma; need full check of `44`–`56`
- [ ] **Fax (`57`–`66`)**: `SendingFaxScreen` still `StatefulWidget`; need full check of `57`–`66`
- [ ] **Articles (`67`–`70`)**: Need full check against Figma specs `67`–`70`
- [ ] **Profile, Help & Legal (`71`–`85`)**: `ProfileScreen`, `EditProfileScreen`, `HelpFaqScreen`, `ContactSupportScreen`, `ContactSentScreen`, `TermsConditionsScreen`, `PrivacyPolicyScreen` diverge substantially from Figma; `ProfileScreen` still `StatefulWidget`

## Verification Gates
- [x] `analyze_files`: 0 errors (verified 2026-12-01)
- [x] `flutter test test/widget_test.dart test/ui_audit_test.dart`: 133 passed (verified 2026-12-01)
- [ ] `flutter test test/screenshot_test.dart` / updated goldens after final UI fixes
- [ ] Android build validation (`flutter build apk --debug`)
