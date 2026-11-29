import 'package:flutter/material.dart';
import 'screens/onboarding/splash_screen.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/create_account_screen.dart';
import 'screens/auth/verify_email_screen.dart';
import 'screens/forgot_password/forgot_password_screen.dart';
import 'screens/forgot_password/forgot_password_code_screen.dart';
import 'screens/forgot_password/reset_password_screen.dart';
import 'screens/forgot_password/password_changed_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/home/notifications_screen.dart';
import 'screens/home/notifications_empty_screen.dart';
import 'screens/home/notification_settings_screen.dart';
import 'screens/home/no_internet_screen.dart';
import 'screens/ai_chat/ai_chat_landing_screen.dart';
import 'screens/ai_chat/ai_disclaimer_screen.dart';
import 'screens/ai_chat/ai_tool_screen.dart';
import 'screens/ai_chat/chat_conversation_screen.dart';
import 'screens/ai_chat/chat_history_screen.dart';
import 'screens/ai_chat/new_chat_screen.dart';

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

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        welcome: (_) => const WelcomeScreen(),
        login: (_) => const LoginScreen(),
        createAccount: (_) => const CreateAccountScreen(),
        verifyEmail: (_) => const VerifyEmailScreen(),
        forgotPassword: (_) => const ForgotPasswordScreen(),
        forgotPasswordCode: (_) => const ForgotPasswordCodeScreen(),
        resetPassword: (_) => const ResetPasswordScreen(),
        passwordChanged: (_) => const PasswordChangedScreen(),
        home: (_) => const HomeScreen(),
        notifications: (_) => const NotificationsScreen(),
        notificationsEmpty: (_) => const NotificationsEmptyScreen(),
        notificationSettings: (_) => const NotificationSettingsScreen(),
        noInternet: (_) => const NoInternetScreen(),
        aiChat: (_) => const AiChatLandingScreen(),
        newChat: (_) => const NewChatScreen(),
        chat: (_) => const ChatConversationScreen(),
        chatHistory: (_) => const ChatHistoryScreen(),
        chatHistoryEmpty: (_) => const ChatHistoryScreen(empty: true),
        aiDisclaimer: (_) => const AiDisclaimerScreen(),
        deductionFinder: (_) => const AiToolScreen(),
      };
}
