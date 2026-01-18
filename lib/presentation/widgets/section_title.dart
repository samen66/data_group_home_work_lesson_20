import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';

/// Reusable section title widget with consistent styling
class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final TextAlign textAlign;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: textAlign == TextAlign.center
          ? CrossAxisAlignment.center
          : textAlign == TextAlign.left
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.end,
      children: [
        Text(
          title,
          style: AppTextStyles.h2(context),
          textAlign: textAlign,
        ),
        const SizedBox(height: AppConstants.spacingS),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.accent, // Professional blue accent
            borderRadius: BorderRadius.circular(AppConstants.radiusS),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppConstants.spacingM),
          Text(
            subtitle!,
            style: AppTextStyles.subtitle(context),
            textAlign: textAlign,
          ),
        ],
      ],
    );
  }
}
