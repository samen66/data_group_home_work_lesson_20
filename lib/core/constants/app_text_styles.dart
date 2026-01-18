import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Application typography system with responsive font sizes
class AppTextStyles {
  AppTextStyles._();

  // Headline Styles
  static TextStyle h1(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 48, 36, 32),
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        height: 1.2,
        letterSpacing: -0.5,
      );

  static TextStyle h2(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 40, 32, 28),
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        height: 1.3,
        letterSpacing: -0.3,
      );

  static TextStyle h3(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 32, 28, 24),
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.3,
      );

  static TextStyle h4(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 24, 22, 20),
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.4,
      );

  static TextStyle h5(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 20, 18, 18),
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
        height: 1.4,
      );

  static TextStyle h6(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 18, 16, 16),
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
        height: 1.4,
      );

  // Body Styles
  static TextStyle bodyLarge(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 18, 16, 16),
        fontWeight: FontWeight.normal,
        color: AppColors.textPrimary,
        height: 1.6,
      );

  static TextStyle bodyMedium(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 16, 15, 14),
        fontWeight: FontWeight.normal,
        color: AppColors.textPrimary,
        height: 1.6,
      );

  static TextStyle bodySmall(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 14, 13, 12),
        fontWeight: FontWeight.normal,
        color: AppColors.textSecondary,
        height: 1.6,
      );

  // Caption & Label Styles
  static TextStyle caption(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 12, 12, 11),
        fontWeight: FontWeight.normal,
        color: AppColors.textLight,
        height: 1.5,
      );

  static TextStyle button(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 16, 15, 14),
        fontWeight: FontWeight.w600,
        color: AppColors.textOnPrimary,
        letterSpacing: 0.5,
      );

  static TextStyle subtitle(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 16, 15, 14),
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
        height: 1.5,
      );

  // Helper method for responsive font sizes
  static double _responsiveFontSize(
    BuildContext context,
    double desktop,
    double tablet,
    double mobile,
  ) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1024) {
      return desktop;
    } else if (width > 600) {
      return tablet;
    } else {
      return mobile;
    }
  }
}
