import 'package:btth1/core/constants/app_assets.dart';
import 'package:btth1/core/theme/app_colors.dart';
import 'package:btth1/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App loading screen — shown on launch while the app initializes.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const Duration loadDuration = Duration(seconds: 2);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const String _appName = 'Jobspot';
  static const double _logoWidth = 88;
  static const double _logoToTitleGap = 18;
  static const double _titleFontSize = 26;

  @override
  void initState() {
    super.initState();
    _openOnboardingWhenReady();
  }

  Future<void> _openOnboardingWhenReady() async {
    await Future<void>.delayed(SplashScreen.loadDuration);
    if (!mounted) return;

    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppAssets.logo, width: _logoWidth, fit: BoxFit.contain),
            const SizedBox(height: _logoToTitleGap),
            Text(
              _appName,
              style: GoogleFonts.poppins(
                fontSize: _titleFontSize,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
                height: 1.0,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
