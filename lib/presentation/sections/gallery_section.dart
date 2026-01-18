import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/product_repository.dart';
import '../widgets/section_title.dart';
import '../widgets/responsive_layout.dart';

/// Gallery section showcasing furniture images
class GallerySection extends StatelessWidget {
  const GallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = ProductRepository();
    final products = repository.getFeaturedProducts();

    // Flatten all images from all products
    final allImages = products
        .expand((product) => product.images)
        .take(12)
        .toList();

    return Container(
      color: AppColors.background,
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
              title: AppConstants.galleryTitle,
              subtitle: AppConstants.galleryTitleEn,
            ),
            const SizedBox(height: AppConstants.spacingXxl),
            ResponsiveBuilder(
              builder: (context, deviceType) {
                final columns = ResponsiveLayout.gridColumns(
                  context,
                  mobile: 2,
                  tablet: 3,
                  desktop: 4,
                );

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: AppConstants.spacingM,
                    mainAxisSpacing: AppConstants.spacingM,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: allImages.length,
                  itemBuilder: (context, index) {
                    return _GalleryItem(
                      imagePath: allImages[index],
                      onTap: () => _showImageDialog(context, allImages[index]),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showImageDialog(BuildContext context, String imagePath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.radiusL),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: AppColors.surfaceVariant,
                      child: const Center(
                        child: Icon(
                          Icons.broken_image,
                          size: 64,
                          color: AppColors.textLight,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 32),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GalleryItem extends StatefulWidget {
  final String imagePath;
  final VoidCallback onTap;

  const _GalleryItem({
    required this.imagePath,
    required this.onTap,
  });

  @override
  State<_GalleryItem> createState() => _GalleryItemState();
}

class _GalleryItemState extends State<_GalleryItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: AppConstants.animationNormal,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? AppColors.shadow.withOpacity(0.3)
                    : AppColors.shadow,
                blurRadius: _isHovered ? 20 : 10,
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  widget.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: AppColors.surfaceVariant,
                      child: const Center(
                        child: Icon(
                          Icons.broken_image,
                          size: 48,
                          color: AppColors.textLight,
                        ),
                      ),
                    );
                  },
                ),
                AnimatedOpacity(
                  duration: AppConstants.animationNormal,
                  opacity: _isHovered ? 1.0 : 0.0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.5),
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.zoom_in,
                        color: Colors.white,
                        size: 48,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
