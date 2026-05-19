import 'package:btth1/core/constants/app_assets.dart';
import 'package:btth1/core/theme/app_colors.dart';
import 'package:btth1/features/auth/presentation/pages/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// First-run onboarding: illustration, headline, and continue action.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const double _horizontalPadding = 24;
  static const double _brandFontSize = 18;
  static const double _headingFontSize = 34;
  static const double _subtitleFontSize = 15;
  static const double _nextButtonSize = 60;

  static const String _subtitle =
      'Explore all the most exciting job roles based on your '
      'interest and study major.';

  void _onContinue(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final headingStyle = GoogleFonts.poppins(
      fontSize: _headingFontSize,
      fontWeight: FontWeight.w700,
      color: AppColors.black,
      height: 1.25,
    );

    final orangeHighlight = headingStyle.copyWith(
      color: AppColors.accentOrange,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.accentOrange,
      decorationThickness: 2.5,
    );

    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(_horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Jobspot',
                  style: GoogleFonts.poppins(
                    fontSize: _brandFontSize,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Center(
                  child: Image.asset(
                    AppAssets.onboardingIllustration,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text.rich(
                TextSpan(
                  style: headingStyle,
                  children: [
                    const TextSpan(text: 'Find Your\n'),
                    TextSpan(text: 'Dream Job', style: orangeHighlight),
                    const TextSpan(text: '\nHere!'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _subtitle,
                style: GoogleFonts.poppins(
                  fontSize: _subtitleFontSize,
                  fontWeight: FontWeight.w400,
                  color: AppColors.onboardingSubtitle,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: _OnboardingNextButton(
                  size: _nextButtonSize,
                  onPressed: () => _onContinue(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingNextButton extends StatelessWidget {
  const _OnboardingNextButton({required this.size, required this.onPressed});

  final double size;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.onboardingButtonNavy,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: const Icon(
            Icons.arrow_forward,
            color: AppColors.white,
            size: 28,
          ),
        ),
      ),
    );
  }
}
