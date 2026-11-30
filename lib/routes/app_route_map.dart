import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../screens/onboarding/splash_screen.dart';
import '../screens/onboarding/welcome_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/create_account_screen.dart';
import '../screens/auth/verify_email_screen.dart';
import '../screens/forgot_password/forgot_password_screen.dart';
import '../screens/forgot_password/forgot_password_code_screen.dart';
import '../screens/forgot_password/reset_password_screen.dart';
import '../screens/forgot_password/password_changed_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/home/notifications_screen.dart';
import '../screens/home/notifications_empty_screen.dart';
import '../screens/home/notification_settings_screen.dart';
import '../screens/home/no_internet_screen.dart';
import '../screens/ai_chat/ai_chat_landing_screen.dart';
import '../screens/ai_chat/ai_disclaimer_screen.dart';
import '../screens/ai_chat/ai_tool_screen.dart';
import '../screens/ai_chat/chat_conversation_screen.dart';
import '../screens/ai_chat/chat_history_screen.dart';
import '../screens/ai_chat/new_chat_screen.dart';
import '../screens/tax_services/tax_services_screen.dart';
import '../screens/tax_services/tax_service_screens.dart';
import '../screens/documents/documents_screen.dart';
import '../screens/documents/document_screens.dart';
import '../screens/fax/fax_screens.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/profile/profile_screens.dart';
import '../screens/subscription/subscription_screen.dart';
import '../screens/subscription/subscription_screens.dart';
import '../screens/articles/articles_screen.dart';
import '../screens/articles/article_screens.dart';
import '../screens/fax/send_fax_screen.dart';
import '../screens/help/help_faq_screen.dart';
import '../screens/help/help_screens.dart';
import '../screens/legal/legal_screens.dart';

import 'app_routes.dart';

Map<String, WidgetBuilder> buildAppRouteMap() => {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.welcome: (_) => const WelcomeScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.createAccount: (_) => const CreateAccountScreen(),
        AppRoutes.verifyEmail: (_) => const VerifyEmailScreen(),
        AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
        AppRoutes.forgotPasswordCode: (_) => const ForgotPasswordCodeScreen(),
        AppRoutes.resetPassword: (_) => const ResetPasswordScreen(),
        AppRoutes.passwordChanged: (_) => const PasswordChangedScreen(),
        AppRoutes.home: (_) => const HomeScreen(),
        AppRoutes.notifications: (_) => const NotificationsScreen(),
        AppRoutes.notificationsEmpty: (_) => const NotificationsEmptyScreen(),
        AppRoutes.notificationSettings: (_) => const NotificationSettingsScreen(),
        AppRoutes.noInternet: (_) => const NoInternetScreen(),
        AppRoutes.aiChat: (_) => const AiChatLandingScreen(),
        AppRoutes.newChat: (_) => const NewChatScreen(),
        AppRoutes.chat: (_) => const ChatConversationScreen(),
        AppRoutes.chatHistory: (_) => const ChatHistoryScreen(),
        AppRoutes.chatHistoryEmpty: (_) => const ChatHistoryScreen(empty: true),
        AppRoutes.aiDisclaimer: (_) => const AiDisclaimerScreen(),
        AppRoutes.deductionFinder: (_) => const AiToolScreen(),
        AppRoutes.taxServices: (_) => const TaxServicesScreen(),
        AppRoutes.irsServices: (_) => const IrsServicesScreen(),
        AppRoutes.nearbyOffices: (_) => const NearbyOfficesScreen(),
        AppRoutes.stateAgency: (_) => const StateAgencySelectScreen(),
        AppRoutes.stateAgencyDetails: (context) {
          final state =
              Get.arguments as String?;
          return StateAgencyDetailsScreen(state: state ?? 'California');
        },
        AppRoutes.idmeAccount: (_) => const IdmeAccountScreen(),
        AppRoutes.paymentPortal: (_) => const PaymentPortalScreen(),
        AppRoutes.irsForms: (_) => const IrsFormsScreen(),
        AppRoutes.irsFormDetails: (context) {
          final form =
              Get.arguments as String?;
          return IrsFormDetailsScreen(formName: form ?? 'Form W-2');
        },
        AppRoutes.documents: (_) => const DocumentsScreen(),
        AppRoutes.categories: (_) => const DocumentCategoriesScreen(),
        AppRoutes.pdfs: (_) => const PdfFilesScreen(),
        AppRoutes.uploadDocument: (_) => const UploadDocumentScreen(),
        AppRoutes.renameDocument: (_) => const RenameDocumentScreen(),
        AppRoutes.pdfEditor: (_) => const PdfEditorScreen(),
        AppRoutes.selectDocument: (_) => const SelectDocumentScreen(),
        AppRoutes.previewFax: (_) => const PreviewFaxScreen(),
        AppRoutes.addFaxDetails: (_) => const AddFaxDetailsScreen(),
        AppRoutes.sendingFax: (_) => const SendingFaxScreen(),
        AppRoutes.faxSent: (_) => const FaxSentScreen(),
        AppRoutes.faxFailed: (_) => const FaxFailedScreen(),
        AppRoutes.faxHistory: (_) => const FaxHistoryScreen(),
        AppRoutes.faxDetails: (_) => const FaxDetailsScreen(),
        AppRoutes.profile: (_) => const ProfileScreen(),
        AppRoutes.editProfile: (_) => const EditProfileScreen(),
        AppRoutes.changePassword: (_) => const ChangePasswordScreen(),
        AppRoutes.dataPrivacy: (_) => const DataPrivacyScreen(),
        AppRoutes.downloadData: (_) => const DownloadDataScreen(),
        AppRoutes.deleteAccount: (_) => const DeleteAccountScreen(),
        AppRoutes.accountDeleted: (_) => const AccountDeletedScreen(),
        AppRoutes.subscription: (_) => const SubscriptionScreen(),
        AppRoutes.subscriptionDetails: (_) => const SubscriptionDetailsScreen(),
        AppRoutes.trialExpired: (_) => const TrialExpiredScreen(),
        AppRoutes.purchaseSuccess: (_) => const PurchaseSuccessScreen(),
        AppRoutes.articles: (_) => const ArticlesScreen(),
        AppRoutes.articleDetails: (context) {
          final title = Get.arguments as String?;
          return ArticleDetailsScreen(
            title: title ?? 'Understanding Tax Brackets',
          );
        },
        AppRoutes.savedArticles: (_) => const SavedArticlesScreen(),
        AppRoutes.savedArticlesEmpty: (_) => const SavedArticlesScreen(empty: true),
        AppRoutes.sendFax: (_) => const SendFaxScreen(),
        AppRoutes.helpFaq: (_) => const HelpFaqScreen(),
        AppRoutes.contactSupport: (_) => const ContactSupportScreen(),
        AppRoutes.contactSent: (_) => const ContactSentScreen(),
        AppRoutes.terms: (_) => const TermsConditionsScreen(),
        AppRoutes.privacy: (_) => const PrivacyPolicyScreen(),
      };
