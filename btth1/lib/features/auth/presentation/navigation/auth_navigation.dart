import 'package:btth1/features/auth/presentation/pages/check_email_screen.dart';
import 'package:btth1/features/auth/presentation/pages/forgot_password_screen.dart';
import 'package:btth1/features/auth/presentation/pages/login_screen.dart';
import 'package:btth1/features/auth/presentation/pages/sign_up_screen.dart';
import 'package:btth1/features/auth/presentation/pages/success_screen.dart';
import 'package:btth1/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/material.dart';

abstract final class AuthNavigation {
  static Route<void> _route(Widget page) =>
      MaterialPageRoute<void>(builder: (_) => page);

  static void openSignUp(BuildContext context) {
    Navigator.of(context).push(_route(const SignUpScreen()));
  }

  static void openForgotPassword(BuildContext context) {
    Navigator.of(context).push(_route(const ForgotPasswordScreen()));
  }

  static void openCheckEmail(BuildContext context, String email) {
    Navigator.of(context).push(_route(CheckEmailScreen(email: email)));
  }

  static void openSuccess(BuildContext context) {
    Navigator.of(context).push(_route(const SuccessScreen()));
  }

  static void openHome(BuildContext context) {
    Navigator.of(context).push(_route(const HomeScreen()));
  }

  static void openHomeAndClearStack(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      _route(const HomeScreen()),
      (route) => false,
    );
  }

  static void backToLogin(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      _route(const LoginScreen()),
      (route) => false,
    );
  }

  static void pop(BuildContext context) => Navigator.of(context).pop();
}
