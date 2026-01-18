import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/section_title.dart';
import '../widgets/responsive_layout.dart';

/// About Us section with company story and values
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        vertical: ResponsiveLayout.value(
          context: context,
          mobile: AppConstants.spacingXxl,
          tablet: AppConstants.spacingXxxl,
          desktop: AppConstants.spacingXxxl * 1.5,
        ),
      ),
      child: MaxWidthContainer(
        child: ResponsiveBuilder(
          builder: (context, deviceType) {
            final isMobile = deviceType == DeviceType.mobile;
            
            if (isMobile) {
              return Column(
                children: [
                  SectionTitle(
                    title: AppConstants.aboutTitle,
                    subtitle: AppConstants.aboutTitleEn,
                  ),
                  const SizedBox(height: AppConstants.spacingXl),
                  _buildImage(context),
                  const SizedBox(height: AppConstants.spacingXl),
                  _buildContent(context),
                ],
              );
            }

            return Column(
              children: [
                SectionTitle(
                  title: AppConstants.aboutTitle,
                  subtitle: AppConstants.aboutTitleEn,
                ),
                const SizedBox(height: AppConstants.spacingXxl),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: _buildImage(context)),
                    const SizedBox(width: AppConstants.spacingXxl),
                    Expanded(child: _buildContent(context)),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return Container(
      height: 400,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusXl),
        color: AppColors.gray50, // Neutral gray background
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusXl),
        child: Center(
          child: Icon(
            Icons.storefront,
            size: 120,
            color: AppColors.gray400, // Neutral gray icon
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppConstants.companyDescription,
          style: AppTextStyles.bodyLarge(context),
        ),
        const SizedBox(height: AppConstants.spacingXl),
        _buildStatRow(
          context,
          icon: Icons.verified,
          title: 'Качество',
          description: 'Только проверенные производители',
        ),
        const SizedBox(height: AppConstants.spacingL),
        _buildStatRow(
          context,
          icon: Icons.people,
          title: 'Опыт',
          description: 'Многолетний опыт работы',
        ),
        const SizedBox(height: AppConstants.spacingL),
        _buildStatRow(
          context,
          icon: Icons.thumb_up,
          title: 'Удовлетворенность',
          description: 'Довольные клиенты по всему Алматы',
        ),
      ],
    );
  }

  Widget _buildStatRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          decoration: BoxDecoration(
            color: AppColors.accent, // Professional blue accent
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(width: AppConstants.spacingM),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.h6(context),
              ),
              const SizedBox(height: AppConstants.spacingXs),
              Text(
                description,
                style: AppTextStyles.bodyMedium(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
