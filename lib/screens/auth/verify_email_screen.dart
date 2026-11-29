import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final List<String> _otpValues = ['4', '8', '2'];
  final int _focusedIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                const SizedBox(height: 12),
                Row(
                  children: [
                    const CircularBackButton(),
                    const Expanded(
                      child: Text(
                        'Verify your email',
                        style: AppTextStyles.heading4,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 40), // Spacer balancing back button
                  ],
                ),
                const Spacer(),
                const CircularIconBadge(
                  icon: Icons.mail_outline_rounded,
                  size: 96,
                  backgroundColor: Color(0xFFE0F7FA),
                  iconColor: AppColors.primary,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Check your inbox',
                  style: AppTextStyles.heading1,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    children: const [
                      TextSpan(text: 'We sent a 6-digit code to '),
                      TextSpan(
                        text: 'keira@example.com',
                        style: TextStyle(color: AppColors.textPrimary),
                      ),
                      TextSpan(text: '.\nEnter it below to activate your account.'),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                OtpInputRow(
                  length: 6,
                  values: _otpValues,
                  focusedIndex: _focusedIndex,
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't get it? ",
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      'Resend in 00:34',
                      style: AppTextStyles.bodySmall.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: 'Verify Email',
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                  },
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'Wrong email? Change it',
                    style: AppTextStyles.linkBold.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
