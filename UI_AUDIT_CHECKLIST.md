# UI Audit Checklist

Last Updated: 2026-12-03

Legend: `[x]` Verified match & API-integrated | `[~]` Minor visual nuance (e.g. test image pre-cache or external map/WebView placeholder)

## Onboarding & Auth (`01`–`09`)
- [x] `/` Splash (`01-splash-screen.png`) — GetX `SplashScreenController`, `#E1F6F6` background, session auto-routing
- [x] `/welcome` Welcome (`02-splash-screen.png`) — local bundled photos & smooth GetX CTA navigation
- [x] `/login` Log In (`03-log-in.png`) — `AuthService.login`, Figma left-aligned logo & validation
- [x] `/create-account` Create Account (`04-create-account.png`) — `AuthService.register`, phone & password rules
- [x] `/verify-email` Verify Email (`05-verify-email-after-sign-up.png`) — interactive 6-digit OTP & `resendOtp`
- [x] `/forgot-password` Forgot Password (`06-forgot-password-enter-email.png`) — `AuthService.forgotPassword`
- [x] `/forgot-password-code` Verification Code (`07-forgot-password-verification-code.png`) — interactive OTP + resend
- [x] `/reset-password` Reset Password (`08-forgot-password-reset-password.png`) — `AuthService.resetPassword`
- [x] `/password-changed` Password Changed (`09-password-changed-success.png`) — matches Figma

## Home & Notifications (`10`–`14`)
- [x] `/home` Homepage (`Homepage.png`) — `UserService.getHome`, `SessionController`, interactive ask bar & chips
- [x] `/notifications` Notifications (`10-new-notifications-all-types.png`) — `ContentService.listNotifications` & filters
- [x] `/notifications-empty` Notifications Empty (`11-new-notifications-empty.png`) — matches Figma
- [x] `/notification-settings` Notification Settings (`12-new-notification-settings.png`) — `UserService.updateNotificationSettings`
- [x] `/no-internet` No Internet (`13-new-no-internet-error-state.png`) — retry connectivity check

## AI Chat (`14`–`27`)
- [x] `/ai-disclaimer` AI Disclaimer (`14-ai-disclaimer-first-chat.png`) — `UserService.acceptAiDisclaimer`
- [x] `/ai-chat` AI Chat Landing (`15-ai-chat.png`) — tool launch, prompts, mic/file sheets
- [x] `/new-chat` New Chat (`16-new-chat.png`) — `ChatService.startChat`
- [x] `/chat` Chat Conversation (`17-continue-chat.png`) — `ChatService.sendMessage`, error handling (`CHAT_LIMIT_REACHED`)
- [x] `/chat-history` Chat History (`18-chat-history.png`) — `ChatService.listChats` & delete chat API
- [x] `/chat-history-empty` Chat History Empty (`21-new-chat-history-empty.png`) — hides filters on empty state
- [x] `/deduction-finder` AI Tool (`27-new-ai-tool-deduction-finder-template-for-4-tools.png`) — interactive form -> chat prompt

## Subscription (`28`–`33`)
- [x] `/subscription` Choose Subscription (`28-choose-subscription.png`, `32`) — `UserService.listPlans` & `activatePlan`
- [x] `/subscription-details` Subscription Details (`30-subscription-details.png`) — `SessionController` plan status
- [x] `/trial-expired` Trial Expired (`31-trial-expired-paywall.png`) — `AppAssets.subscriptionImage`, `restorePurchases`
- [x] `/purchase-success` Purchase Success (`33-new-subscription-purchase-success.png`) — matches Figma

## Tax Services (`34`–`42`)
- [x] `/tax-services` Tax Services (`34-tax-services.png`) — rebuilt cards & ID.me asset
- [x] `/irs-services` IRS Services (`35-irs-services-call-website.png`) — `dialPhone` / `openExternalUrl`
- [x] `/nearby-offices` Nearby Offices (`36-nearby.png`) — `ContentService.nearbyOffices`, bundled map & office photos
- [x] `/state-agency` State Tax Agency (`38-state-tax-agency-select-state.png`) — `ContentService.listStates`
- [x] `/state-agency-details` State Tax Agency Details (`39-state-tax-agency-details.png`) — `Franchise Tax Board` + dial/url actions
- [x] `/idme-account` ID.me Account (`40-idme-account.png`) — ID.me logo & `openExternalUrl`
- [x] `/payment-portal` Payment Portal (`41-payment-portal.png`) — `Material` wrapper & `openExternalUrl`

## Documents & PDF (`43`–`55`)
- [x] `/documents` Documents (`43-documents.png`, `44-documents.png`) — full diamond hero banner, `listDocuments`, delete API
- [x] `/categories` Categories (`46-categories.png`) — search & folder counts
- [x] `/pdfs` PDFs (`47-pdfs.png`) — `PdfFilesScreenController` (`listDocuments`, search, delete)
- [x] `/upload-document` Upload Document (`52-new-upload-choose-category.png`) — `FilePicker.pickFiles` & `uploadDocument`
- [x] `/rename-document` Rename Document (`51-new-rename-document.png`) — `DocumentFaxService.renameDocument`
- [x] `/irs-forms` IRS Forms (`48-irs-forms-browse.png`) — `ContentService.listIrsForms` & filter pills
- [x] `/irs-form-details` IRS Form Details (`49-irs-form-details.png`) — metadata, preview & download
- [x] `/pdf-editor` PDF Editor (`50`, `53`) — interactive canvas & save

## Fax (`56`–`65`)
- [x] `/send-fax` Send Fax (`56-send-fax.png`) — printer hero illustration & 4-step workflow cards
- [x] `/select-document` Select Document (`57-select-document.png`) — tabs, search, category pill, `listDocuments`
- [x] `/preview-fax` Preview & Edit (`58-preview-and-edit.png`) — 1040 preview card, `1 / 8`, 4-tool bar
- [x] `/add-fax-details` Add Fax Details (`59-add-details.png`) — `DocumentFaxService.sendFax`
- [x] `/sending-fax` Sending Fax (`60-sending-fax.png`) — printer illustration, progress bar & metadata card
- [x] `/fax-sent` Fax Sent (`61-fax-sent.png`) — `success icon image.png`, receipt KV card, History & Send Another CTAs
- [x] `/fax-failed` Fax Failed (`62-fax-failed-retry.png`) — failure status badge, Retry Fax & Edit Details actions
- [x] `/fax-history` Fax History (`63-fax-history.png`) — `DocumentFaxService.listFaxes` & status filter pills
- [x] `/fax-details` Fax Details (`64-fax-details.png`) — gradient banner, Queued/Sending/Delivered timeline

## Articles (`66`–`69`)
- [x] `/articles` Articles (`66-articles.png`) — `ContentService.listArticles` & bookmark toggle
- [x] `/article-details` Article Details (`67-details.png`) — hero image, bookmark & share actions
- [x] `/saved-articles` & `/saved-articles-empty` (`68`, `69`) — `savedOnly: true` & empty state

## Profile, Help & Legal (`70`–`84`)
- [x] `/profile` Profile (`70-profile-updated-menu.png`) — rebuilt Figma menu, `SessionController`, logout confirmation
- [x] `/edit-profile` Edit Profile (`71-edit-profile.png`) — `UserService.updateProfile` multipart + avatar picker
- [x] `/change-password` Change Password (`72-change-password.png`) — `AuthService.changePassword`, `SECURITY` header layout
- [x] `/data-privacy` Data & Privacy (`73-data-privacy.png`) — `UserService.updatePrivacy`, `deleteAllChats`, `deleteAllDocuments`
- [x] `/download-my-data` Download My Data (`76-new-download-my-data.png`) — `UserService.exportMyData`, export checklist card
- [x] `/delete-account` & `/account-deleted` (`74`, `75`) — warning card, DELETE confirmation, `UserService.deleteAccount`
- [x] `/help-faqs` Help & FAQs (`80-help-faqs.png`) — `ContentService.listFaqs`
- [x] `/contact-support` & `/contact-sent` (`81`, `82`) — `ContentService.createSupportTicket` + screenshot picker
- [x] `/terms` & `/privacy` (`83`, `84`) — `LegalScreenController` wired to `ContentService.getLegalContent`
