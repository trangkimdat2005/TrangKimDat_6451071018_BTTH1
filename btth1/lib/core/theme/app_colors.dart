import 'package:flutter/material.dart';

/// Brand colors used across the app.
abstract final class AppColors {
  /// Deep navy splash background from the Jobspot design.
  static const Color splashBackground = Color(0xFF130160);

  static const Color white = Color(0xFFFFFFFF);

  /// Primary navy for titles, labels, and primary actions.
  static const Color primaryNavy = Color(0xFF0D0140);

  /// Onboarding screen background.
  static const Color onboardingBackground = Color(0xFFF9F9F9);

  /// Highlight for "Dream Job", sign-up links, etc.
  static const Color accentOrange = Color(0xFFFCA34D);

  /// Circular next button on onboarding.
  static const Color onboardingButtonNavy = Color(0xFF0B0033);

  /// Onboarding subtitle text.
  static const Color onboardingSubtitle = Color(0xFF524B6B);

  static const Color black = Color(0xFF000000);

  /// Secondary / placeholder text on login.
  static const Color textMuted = Color(0xFF9E9E9E);

  /// Remember-me checkbox tint.
  static const Color checkboxFill = Color(0xFFD6CEFF);

  /// Google sign-in button background on login.
  static const Color googleButtonBackground = Color(0xFFF3F3F3);

  /// Lilac background for sign-up with Google button.
  static const Color signUpGoogleLilac = Color(0xFFD6D1FF);

  /// Lilac background for forgot-password "Back to login" button.
  static const Color forgotPasswordLilac = Color(0xFFD6CDFE);

  /// Subtle shadow for input fields.
  static const Color fieldShadow = Color(0x1A000000);
}
