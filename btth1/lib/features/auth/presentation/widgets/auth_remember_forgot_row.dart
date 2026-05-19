import 'package:btth1/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Remember-me checkbox and forgot-password link row.
class AuthRememberForgotRow extends StatelessWidget {
  const AuthRememberForgotRow({
    super.key,
    required this.rememberMe,
    required this.onRememberMeChanged,
    this.onForgotPasswordTap,
  });

  final bool rememberMe;
  final ValueChanged<bool?> onRememberMeChanged;
  final VoidCallback? onForgotPasswordTap;

  static const double _checkboxSize = 22;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => onRememberMeChanged(!rememberMe),
          borderRadius: BorderRadius.circular(6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _RememberMeCheckbox(
                value: rememberMe,
                onChanged: onRememberMeChanged,
              ),
              const SizedBox(width: 8),
              Text(
                'Remember me',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: onForgotPasswordTap,
          child: Text(
            'Forgot Password ?',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryNavy,
            ),
          ),
        ),
      ],
    );
  }
}

/// Rounded lilac checkbox — always visible (unchecked and checked).
class _RememberMeCheckbox extends StatelessWidget {
  const _RememberMeCheckbox({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      button: true,
      child: GestureDetector(
        onTap: () => onChanged(!value),
        child: Container(
          width: AuthRememberForgotRow._checkboxSize,
          height: AuthRememberForgotRow._checkboxSize,
          decoration: BoxDecoration(
            color: AppColors.checkboxFill,
            borderRadius: BorderRadius.circular(6),
          ),
          alignment: Alignment.center,
          child: value
              ? const Icon(Icons.check, size: 16, color: AppColors.primaryNavy)
              : null,
        ),
      ),
    );
  }
}
