# Agent Handoff

Last Updated: 2026-12-01 20:18 (+06)

## Project Overview
- **Project**: `TaxRelief GPT` (`d:\tax_relief_gpt`)
- **Stack**: Flutter (Dart SDK 3.13.4), GetX (`get: ^4.7.3`), offline bundled fonts (`PlusJakartaSans`, `Manrope`, `Inter`, `PlayfairDisplay`).
- **Source of Truth**: `tax app full ui png/*.png`, `design/figma/specs/*.txt` (85 spec files), `design/figma/tokens.json`, and `build/DESIGN_NOTES.md`.

## Verified Baseline State (Recovered)
- **Static Analysis (`analyze_files`)**: 0 errors.
- **Tests (`flutter test test/widget_test.dart test/ui_audit_test.dart`)**: 133 passed (all 65 routes render without exceptions at `360x640` and `440x956`).
- **Golden Screenshots (`test/goldens/*.png`)**: Generated at 2026-12-01 19:45 (all 65 routes).
- **File Length Constraint (`<= 200` lines/file)**: All current Dart files in `lib/` are `<= 200` lines.
- **Offline Fonts**: `GoogleFonts` removed; local font families bundled in `assets/fonts/` and `pubspec.yaml`.

## Previous Session Stopping Point
The previous session stopped right after:
1. Converting ~28 screens to `StatelessWidget` + `GetBuilder<*Controller>` + `Get` navigation.
2. Fixing OTP row overflow (`lib/widgets/otp_input_row.dart`, `lib/screens/forgot_password/forgot_password_code_screen.dart`), `AiChatHeader` overlap, and `AppTextStyles` font family at 19:43-19:44.
3. Updating `test/goldens/*.png` at 19:45.

## Remaining Work
1. **Rule & GetX Cleanup**:
   - Replace `Image.network` in `lib/screens/home/components/tax_resources_section.dart` with local asset.
   - Replace remaining `Navigator.of` calls in `lib/screens/help/help_screens.dart` with GetX navigation.
   - Convert remaining 12 `StatefulWidget` classes (`SplashScreen`, `ForgotPasswordCodeScreen`, `NotificationsScreen`, `NotificationSettingsScreen`, `ProfileScreen`, `StateAgencySelectScreen`, `SendingFaxScreen`, and 5 AI Chat files) to GetX controllers or clean stateless patterns.
2. **Figma UI Pixel-Parity**:
   - Audit and fix screens that currently diverge significantly from Figma specs/PNGs (notably Profile/Edit Profile, Help & FAQs / Contact Support / Message Sent, Legal Terms/Privacy, Trial Expired Paywall, PDF Editor, Upload/Rename Document, Nearby Offices, Tax Services/Documents/Fax/Articles/Subscription/Auth/Home gaps).
3. **Final Verification**:
   - Re-run `analyze_files`, `flutter test`, regenerate goldens (`--update-goldens`), and validate Android debug APK build.

## Next Immediate Task
1. Inspect `design/figma/specs/10-homepage.txt` and fix `Image.network` + Home Figma parity in `lib/screens/home/`.
2. Convert remaining `Navigator.of` / `StatefulWidget` screens to GetX controllers.
