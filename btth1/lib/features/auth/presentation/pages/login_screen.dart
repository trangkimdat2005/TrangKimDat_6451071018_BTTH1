import 'package:btth1/app/injection/injection_container.dart';
import 'package:btth1/core/constants/app_assets.dart';
import 'package:btth1/core/constants/auth_layout.dart';
import 'package:btth1/core/theme/app_colors.dart';
import 'package:btth1/features/auth/domain/entities/login_credentials.dart';
import 'package:btth1/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:btth1/features/auth/presentation/bloc/auth_event.dart';
import 'package:btth1/features/auth/presentation/bloc/auth_state.dart';
import 'package:btth1/features/auth/presentation/navigation/auth_navigation.dart';
import 'package:btth1/features/auth/presentation/widgets/auth_link_footer.dart';
import 'package:btth1/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:btth1/features/auth/presentation/widgets/auth_remember_forgot_row.dart';
import 'package:btth1/features/auth/presentation/widgets/login_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const String _subtitle =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, '
      'sed do eiusmod tempor';

  final _emailController = TextEditingController(
    text: 'brandonelouis@gmail.com',
  );
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin(BuildContext context) {
    context.read<AuthBloc>().add(
          AuthLoginRequested(
            LoginCredentials(
              email: _emailController.text.trim(),
              password: _passwordController.text,
              rememberMe: _rememberMe,
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: InjectionContainer.instance.authBloc,
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            AuthNavigation.openHomeAndClearStack(context);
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
            backgroundColor: AppColors.white,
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
                      'Welcome Back',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryNavy,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        _subtitle,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textMuted,
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    LoginTextField(
                      label: 'Email',
                      controller: _emailController,
                      hintText: 'brandonelouis@gmail.com',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),
                    LoginTextField(
                      label: 'Password',
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    AuthRememberForgotRow(
                      rememberMe: _rememberMe,
                      onRememberMeChanged: (value) {
                        setState(() => _rememberMe = value ?? false);
                      },
                      onForgotPasswordTap: () =>
                          AuthNavigation.openForgotPassword(context),
                    ),
                    const SizedBox(height: 24),
                    AuthPrimaryButton(
                      label: isLoading ? 'LOGGING IN...' : 'LOGIN',
                      backgroundColor: AppColors.primaryNavy,
                      foregroundColor: AppColors.white,
                      onPressed: isLoading
                          ? () {}
                          : () => _onLogin(context),
                    ),
                    const SizedBox(height: 12),
                    AuthPrimaryButton(
                      label: 'SIGN IN WITH GOOGLE',
                      backgroundColor: AppColors.googleButtonBackground,
                      foregroundColor: AppColors.primaryNavy,
                      leading: Image.asset(
                        AppAssets.googleLogo,
                        width: 22,
                        height: 22,
                      ),
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24),
                    AuthLinkFooter(
                      prefix: "You don't have an account yet? ",
                      linkText: 'Sign up',
                      linkKey: const Key('sign_up_link'),
                      onLinkTap: () => AuthNavigation.openSignUp(context),
                    ),
                    const SizedBox(height: 20),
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
