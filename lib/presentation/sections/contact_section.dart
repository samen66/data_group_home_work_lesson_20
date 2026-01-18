import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/section_title.dart';
import '../widgets/responsive_layout.dart';

/// Contact section with phone, address, and working hours
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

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
              title: AppConstants.contactTitle,
              subtitle: AppConstants.contactTitleEn,
            ),
            const SizedBox(height: AppConstants.spacingXxl),
            ResponsiveBuilder(
              builder: (context, deviceType) {
                final isMobile = deviceType == DeviceType.mobile;
                
                if (isMobile) {
                  return Column(
                    children: [
                      _buildContactCard(
                        context,
                        icon: Icons.phone,
                        title: 'Телефон',
                        content: AppConstants.phoneNumber,
                        onTap: () => _launchPhone(),
                      ),
                      const SizedBox(height: AppConstants.spacingL),
                      _buildContactCard(
                        context,
                        icon: Icons.location_on,
                        title: 'Адрес',
                        content: AppConstants.fullAddress,
                        onTap: () => _launchMap(),
                      ),
                      const SizedBox(height: AppConstants.spacingL),
                      _buildContactCard(
                        context,
                        icon: Icons.access_time,
                        title: 'Режим работы',
                        content: AppConstants.workingHoursFull,
                        onTap: null,
                      ),
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildContactCard(
                        context,
                        icon: Icons.phone,
                        title: 'Телефон',
                        content: AppConstants.phoneNumber,
                        onTap: () => _launchPhone(),
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacingL),
                    Expanded(
                      child: _buildContactCard(
                        context,
                        icon: Icons.location_on,
                        title: 'Адрес',
                        content: AppConstants.fullAddress,
                        onTap: () => _launchMap(),
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacingL),
                    Expanded(
                      child: _buildContactCard(
                        context,
                        icon: Icons.access_time,
                        title: 'Режим работы',
                        content: AppConstants.workingHoursFull,
                        onTap: null,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppConstants.spacingXxl),
            _buildSocialMedia(context),
            const SizedBox(height: AppConstants.spacingXxl),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
    required VoidCallback? onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingL),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            decoration: BoxDecoration(
              color: AppColors.accent, // Professional blue accent
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: AppConstants.spacingM),
          Text(
            title,
            style: AppTextStyles.h5(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.spacingS),
          Text(
            content,
            style: AppTextStyles.bodyMedium(context),
            textAlign: TextAlign.center,
          ),
          if (onTap != null) ...[
            const SizedBox(height: AppConstants.spacingM),
            TextButton.icon(
              onPressed: onTap,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Открыть'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.accent,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSocialMedia(BuildContext context) {
    return Column(
      children: [
        Text(
          'Мы в социальных сетях',
          style: AppTextStyles.h5(context),
        ),
        const SizedBox(height: AppConstants.spacingM),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(Icons.facebook, 'Facebook', () {}),
            const SizedBox(width: AppConstants.spacingM),
            _buildSocialButton(Icons.photo_camera, 'Instagram', () {}),
            const SizedBox(width: AppConstants.spacingM),
            _buildSocialButton(Icons.telegram, 'Telegram', () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusRound),
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        decoration: BoxDecoration(
          color: AppColors.accent.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: AppColors.accent,
          size: 28,
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        const SizedBox(height: AppConstants.spacingM),
        Text(
          '© 2026 ${AppConstants.companyName}. Все права защищены.',
          style: AppTextStyles.caption(context),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppConstants.spacingS),
        Text(
          AppConstants.companySlogan,
          style: AppTextStyles.caption(context).copyWith(
            color: AppColors.accent,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Future<void> _launchPhone() async {
    final uri = Uri.parse('tel:${AppConstants.phoneNumberRaw}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchMap() async {
    final query = Uri.encodeComponent(AppConstants.fullAddress);
    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
