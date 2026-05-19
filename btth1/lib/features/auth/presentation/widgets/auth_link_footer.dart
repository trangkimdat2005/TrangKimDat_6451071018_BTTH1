import 'package:btth1/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Footer with muted prefix text and an orange underlined link.
class AuthLinkFooter extends StatelessWidget {
  const AuthLinkFooter({
    super.key,
    required this.prefix,
    required this.linkText,
    required this.onLinkTap,
    this.linkKey,
  });

  final String prefix;
  final String linkText;
  final VoidCallback onLinkTap;
  final Key? linkKey;

  @override
  Widget build(BuildContext context) {
    final baseStyle = GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.textMuted,
    );

    final linkStyle = baseStyle.copyWith(
      color: AppColors.accentOrange,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.accentOrange,
      fontWeight: FontWeight.w600,
    );

    return Center(
      child: Text.rich(
        TextSpan(
          style: baseStyle,
          children: [
            TextSpan(text: prefix),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: GestureDetector(
                key: linkKey,
                onTap: onLinkTap,
                child: Text(linkText, style: linkStyle),
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
