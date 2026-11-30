import 'package:flutter/material.dart';

import 'app_route_map.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String createAccount = '/create-account';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String forgotPasswordCode = '/forgot-password-code';
  static const String resetPassword = '/reset-password';
  static const String passwordChanged = '/password-changed';
  static const String home = '/home';
  static const String notifications = '/notifications';
  static const String notificationsEmpty = '/notifications-empty';
  static const String notificationSettings = '/notification-settings';
  static const String noInternet = '/no-internet';

  // AI Chat
  static const String aiChat = '/ai-chat';
  static const String newChat = '/new-chat';
  static const String chat = '/chat';
  static const String chatHistory = '/chat-history';
  static const String chatHistoryEmpty = '/chat-history-empty';
  static const String aiDisclaimer = '/ai-disclaimer';
  static const String deductionFinder = '/deduction-finder';

  // Tax Services
  static const String taxServices = '/tax-services';
  static const String irsServices = '/irs-services';
  static const String nearbyOffices = '/nearby-offices';
  static const String stateAgency = '/state-agency';
  static const String stateAgencyDetails = '/state-agency-details';
  static const String idmeAccount = '/idme-account';
  static const String paymentPortal = '/payment-portal';
  static const String irsForms = '/irs-forms';
  static const String irsFormDetails = '/irs-form-details';
  static const String pdfEditor = '/pdf-editor';
  static const String categories = '/categories';
  static const String pdfs = '/pdfs';
  static const String uploadDocument = '/upload-document';
  static const String renameDocument = '/rename-document';

  // Fax
  static const String selectDocument = '/select-document';
  static const String previewFax = '/preview-fax';
  static const String addFaxDetails = '/add-fax-details';
  static const String sendingFax = '/sending-fax';
  static const String faxSent = '/fax-sent';
  static const String faxFailed = '/fax-failed';
  static const String faxHistory = '/fax-history';
  static const String faxDetails = '/fax-details';

  // Documents
  static const String documents = '/documents';

  // Profile / Account
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String changePassword = '/change-password';
  static const String dataPrivacy = '/data-privacy';
  static const String downloadData = '/download-my-data';
  static const String deleteAccount = '/delete-account';
  static const String accountDeleted = '/account-deleted';

  // Subscription
  static const String subscription = '/subscription';
  static const String subscriptionDetails = '/subscription-details';
  static const String trialExpired = '/trial-expired';
  static const String purchaseSuccess = '/purchase-success';

  // Articles
  static const String articles = '/articles';
  static const String articleDetails = '/article-details';
  static const String savedArticles = '/saved-articles';
  static const String savedArticlesEmpty = '/saved-articles-empty';

  // Fax
  static const String sendFax = '/send-fax';

  // Help & Legal
  static const String helpFaq = '/help-faqs';
  static const String contactSupport = '/contact-support';
  static const String contactSent = '/contact-sent';
  static const String terms = '/terms';
  static const String privacy = '/privacy';

  static Map<String, WidgetBuilder> get routes => buildAppRouteMap();
}
