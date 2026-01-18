import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/responsive_layout.dart';

/// Hero section - full-screen landing with logo, slogan, and CTAs
class HeroSection extends StatelessWidget {
  final VoidCallback onViewCatalog;
  final VoidCallback onContact;

  const HeroSection({
    super.key,
    required this.onViewCatalog,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Container(
      height: screenHeight,
      decoration: const BoxDecoration(
        color: AppColors.background, // Pure white background
      ),
      child: MaxWidthContainer(
        child: ResponsiveBuilder(
          builder: (context, deviceType) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                _buildLogo(context, deviceType),
                SizedBox(height: ResponsiveLayout.value(
                  context: context,
                  mobile: AppConstants.spacingXl,
                  tablet: AppConstants.spacingXxl,
                  desktop: AppConstants.spacingXxxl,
                )),
                // Company name
                Text(
                  AppConstants.heroTitle,
                  style: AppTextStyles.h1(context).copyWith(
                    fontSize: ResponsiveLayout.value(
                      context: context,
                      mobile: 48,
                      tablet: 64,
                      desktop: 80,
                    ),
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.spacingM),
                // Slogan
                Text(
                  AppConstants.heroSubtitle,
                  style: AppTextStyles.h4(context).copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.spacingXxl),
                // CTA Buttons
                _buildCTAButtons(context, deviceType),
                const SizedBox(height: AppConstants.spacingXxl),
                // Scroll indicator
                _buildScrollIndicator(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context, DeviceType deviceType) {
    final logoSize = ResponsiveLayout.value(
      context: context,
      mobile: 200.0,
      tablet: 280.0,
      desktop: 350.0,
    );

    // Use logo_light.png for light background
    return Image.asset(
      'lib/assets/logo/logo_light.png',
      width: logoSize,
      height: logoSize,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        // Fallback to dark logo if light logo fails
        return Image.asset(
          'lib/assets/logo/logo_dark.png',
          width: logoSize,
          height: logoSize,
          fit: BoxFit.contain,
        );
      },
    );
  }

  Widget _buildCTAButtons(BuildContext context, DeviceType deviceType) {
    final isMobile = deviceType == DeviceType.mobile;

    if (isMobile) {
      return Column(
        children: [
          CustomButton(
            text: AppConstants.ctaViewCatalog,
            onPressed: onViewCatalog,
            isPrimary: true,
            icon: Icons.shopping_bag_outlined,
            isFullWidth: true,
          ),
          const SizedBox(height: AppConstants.spacingM),
          CustomButton(
            text: AppConstants.ctaContact,
            onPressed: onContact,
            isPrimary: false,
            icon: Icons.phone_outlined,
            isFullWidth: true,
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomButton(
          text: AppConstants.ctaViewCatalog,
          onPressed: onViewCatalog,
          isPrimary: true,
          icon: Icons.shopping_bag_outlined,
        ),
        const SizedBox(width: AppConstants.spacingM),
        CustomButton(
          text: AppConstants.ctaContact,
          onPressed: onContact,
          isPrimary: false,
          icon: Icons.phone_outlined,
        ),
      ],
    );
  }

  Widget _buildScrollIndicator() {
    return Column(
      children: [
        Text(
          'Прокрутите вниз',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textLight,
          ),
        ),
        const SizedBox(height: AppConstants.spacingS),
        Icon(
          Icons.keyboard_arrow_down,
          color: AppColors.textLight,
          size: 32,
        ),
      ],
    );
  }
}
