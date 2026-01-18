import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';

/// Custom button widget with primary and secondary variants
class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final IconData? icon;
  final bool isFullWidth;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.icon,
    this.isFullWidth = false,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = widget.isPrimary
        ? ElevatedButton.styleFrom(
            backgroundColor: _isHovered ? AppColors.accentDark : AppColors.accent,
            foregroundColor: AppColors.textOnPrimary,
            elevation: _isHovered ? 4 : 2,
            padding: EdgeInsets.symmetric(
              horizontal: AppConstants.spacingXl,
              vertical: AppConstants.spacingM,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusM),
            ),
          )
        : OutlinedButton.styleFrom(
            foregroundColor: _isHovered ? AppColors.accentDark : AppColors.accent,
            side: BorderSide(
              color: _isHovered ? AppColors.accentDark : AppColors.accent,
              width: 2,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppConstants.spacingXl,
              vertical: AppConstants.spacingM,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusM),
            ),
          );

    final button = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: AppConstants.animationFast,
        child: widget.isPrimary
            ? ElevatedButton(
                onPressed: widget.onPressed,
                style: buttonStyle,
                child: _buildButtonContent(context),
              )
            : OutlinedButton(
                onPressed: widget.onPressed,
                style: buttonStyle,
                child: _buildButtonContent(context),
              ),
      ),
    );

    return widget.isFullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }

  Widget _buildButtonContent(BuildContext context) {
    if (widget.icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(widget.icon, size: 20),
          const SizedBox(width: AppConstants.spacingS),
          Text(
            widget.text,
            style: AppTextStyles.button(context),
          ),
        ],
      );
    }
    return Text(
      widget.text,
      style: AppTextStyles.button(context),
    );
  }
}
