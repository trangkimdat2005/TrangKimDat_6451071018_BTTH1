import 'package:btth1/app/injection/injection_container.dart';
import 'package:btth1/core/constants/app_assets.dart';
import 'package:btth1/core/constants/auth_layout.dart';
import 'package:btth1/core/theme/app_colors.dart';
import 'package:btth1/features/auth/presentation/navigation/auth_navigation.dart';
import 'package:btth1/features/auth/presentation/widgets/auth_link_footer.dart';
import 'package:btth1/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckEmailScreen extends StatelessWidget {
  const CheckEmailScreen({super.key, required this.email});

  final String email;

  static const double _illustrationHeight = 160;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AuthLayout.horizontalPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AuthLayout.topPadding),
              Text(
                'Check Your Email',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryNavy,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'We have sent the reset password to the email address\n$email',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textMuted,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Center(
                child: Image.asset(
                  AppAssets.checkEmailIllustration,
                  height: _illustrationHeight,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 40),
              AuthPrimaryButton(
                label: 'OPEN YOUR EMAIL',
                backgroundColor: AppColors.primaryNavy,
                foregroundColor: AppColors.white,
                onPressed: () => AuthNavigation.openSuccess(context),
              ),
              const SizedBox(height: 12),
              AuthPrimaryButton(
                label: 'BACK TO LOGIN',
                backgroundColor: AppColors.forgotPasswordLilac,
                foregroundColor: AppColors.white,
                onPressed: () {
                  final navigator = Navigator.of(context);
                  navigator.pop();
                  navigator.pop();
                },
              ),
              const SizedBox(height: 28),
              AuthLinkFooter(
                prefix: 'You have not received the email? ',
                linkText: 'Resend',
                linkKey: const Key('resend_email_link'),
                onLinkTap: () {
                  InjectionContainer.instance.resendPasswordResetEmail(email);
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
