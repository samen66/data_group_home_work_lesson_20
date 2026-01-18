import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/product_repository.dart';
import '../widgets/section_title.dart';
import '../widgets/product_card.dart';
import '../widgets/responsive_layout.dart';

/// Products/Categories section with grid layout
class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = ProductRepository();
    final categories = repository.getCategories();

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
              title: AppConstants.productsTitle,
              subtitle: AppConstants.productsTitleEn,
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
                    childAspectRatio: 0.85,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      category: categories[index],
                      onTap: () {
                        // TODO: Navigate to category detail
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Открыть ${categories[index].name}'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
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
}
