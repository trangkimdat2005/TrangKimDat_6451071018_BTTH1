import 'package:btth1/app/injection/injection_container.dart';
import 'package:btth1/core/constants/app_assets.dart';
import 'package:btth1/core/constants/auth_layout.dart';
import 'package:btth1/core/theme/app_colors.dart';
import 'package:btth1/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:btth1/features/auth/presentation/bloc/auth_event.dart';
import 'package:btth1/features/auth/presentation/bloc/auth_state.dart';
import 'package:btth1/features/auth/presentation/navigation/auth_navigation.dart';
import 'package:btth1/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:btth1/features/auth/presentation/widgets/login_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  static const double _illustrationHeight = 180;

  static const String _subtitle =
      'To reset your password, you need your email or mobile '
      'number that can be authenticated';

  final _emailController = TextEditingController(
    text: 'brandonelouis@gmail.com',
  );

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onResetPassword(BuildContext context) {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your email address.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    context.read<AuthBloc>().add(AuthPasswordResetRequested(email));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: InjectionContainer.instance.authBloc,
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthPasswordResetSent) {
            final email = _emailController.text.trim();
            AuthNavigation.openCheckEmail(context, email);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;
          return Scaffold(
            backgroundColor: AppColors.onboardingBackground,
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AuthLayout.horizontalPadding,
                ),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AuthLayout.topPadding),
                    Text(
                      'Forgot Password?',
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
                        AppAssets.forgotPasswordIllustration,
                        height: _illustrationHeight,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 32),
                    LoginTextField(
                      label: 'Email',
                      controller: _emailController,
                      hintText: 'brandonelouis@gmail.com',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 28),
                    AuthPrimaryButton(
                      label: isLoading ? 'SENDING...' : 'RESET PASSWORD',
                      backgroundColor: AppColors.primaryNavy,
                      foregroundColor: AppColors.white,
                      onPressed: isLoading
                          ? () {}
                          : () => _onResetPassword(context),
                    ),
                    const SizedBox(height: 12),
                    AuthPrimaryButton(
                      label: 'BACK TO LOGIN',
                      backgroundColor: AppColors.forgotPasswordLilac,
                      foregroundColor: AppColors.white,
                      onPressed: () => AuthNavigation.pop(context),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
