import 'package:btth1/core/constants/app_assets.dart';
import 'package:btth1/core/constants/auth_layout.dart';
import 'package:btth1/core/theme/app_colors.dart';
import 'package:btth1/features/auth/presentation/navigation/auth_navigation.dart';
import 'package:btth1/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  static const double _illustrationHeight = 150;

  static const String _subtitle =
      'Your password has been updated, please change your '
      'password regularly to avoid this happening';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AuthLayout.horizontalPadding,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AuthLayout.topPadding),
                    Text(
                      'Successfully',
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
                        _subtitle,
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
                        AppAssets.successIllustration,
                        height: _illustrationHeight,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 48),
                    AuthPrimaryButton(
                      label: 'CONTINUE',
                      backgroundColor: AppColors.primaryNavy,
                      foregroundColor: AppColors.white,
                      onPressed: () => AuthNavigation.backToLogin(context),
                    ),
                    const SizedBox(height: 12),
                    AuthPrimaryButton(
                      label: 'BACK TO LOGIN',
                      backgroundColor: AppColors.forgotPasswordLilac,
                      foregroundColor: AppColors.white,
                      onPressed: () => AuthNavigation.backToLogin(context),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
