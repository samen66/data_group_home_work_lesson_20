import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/section_title.dart';
import '../widgets/feature_card.dart';
import '../widgets/responsive_layout.dart';

/// Why Choose Us section with feature cards
class WhyChooseSection extends StatelessWidget {
  const WhyChooseSection({super.key});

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
        child: Column(
          children: [
            SectionTitle(
              title: AppConstants.whyChooseTitle,
              subtitle: AppConstants.whyChooseTitleEn,
            ),
            const SizedBox(height: AppConstants.spacingXxl),
            ResponsiveBuilder(
              builder: (context, deviceType) {
                final isMobile = deviceType == DeviceType.mobile;
                final columns = isMobile ? 1 : 2;

                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: columns,
                  crossAxisSpacing: AppConstants.spacingL,
                  mainAxisSpacing: AppConstants.spacingL,
                  childAspectRatio: isMobile ? 1.2 : 1.4,
                  children: const [
                    FeatureCard(
                      icon: Icons.verified,
                      title: AppConstants.featureQualityTitle,
                      description: AppConstants.featureQualityDesc,
                    ),
                    FeatureCard(
                      icon: Icons.local_shipping,
                      title: AppConstants.featureDeliveryTitle,
                      description: AppConstants.featureDeliveryDesc,
                    ),
                    FeatureCard(
                      icon: Icons.shield,
                      title: AppConstants.featureWarrantyTitle,
                      description: AppConstants.featureWarrantyDesc,
                    ),
                    FeatureCard(
                      icon: Icons.design_services,
                      title: AppConstants.featureCustomTitle,
                      description: AppConstants.featureCustomDesc,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
