import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/product_category.dart';
import '../../core/constants/app_constants.dart';

/// Repository for managing product and category data
class ProductRepository {
  // Singleton pattern
  static final ProductRepository _instance = ProductRepository._internal();
  factory ProductRepository() => _instance;
  ProductRepository._internal();

  /// Get all product categories
  List<ProductCategory> getCategories() {
    return [
      const ProductCategory(
        id: 'chairs',
        name: AppConstants.categoryChairs,
        icon: Icons.chair,
        thumbnailPath: 'lib/assets/protacts/chair/DC-1698/S179affd4e2fa487ea1977de1ff1f501dZ.webp',
        imageCount: 15,
        hasRealImages: true,
      ),
      const ProductCategory(
        id: 'tables',
        name: AppConstants.categoryTables,
        icon: Icons.table_restaurant,
        thumbnailPath: 'lib/assets/protacts/table/TT-1355/cozoni-frank-side-table-with-magazine-holder-cozoni-us-1_1024x1024.webp',
        imageCount: 3,
        hasRealImages: true,
      ),
      const ProductCategory(
        id: 'sofas',
        name: AppConstants.categorySofas,
        icon: Icons.weekend,
        imageCount: 0,
        hasRealImages: false,
      ),
      const ProductCategory(
        id: 'wardrobes',
        name: AppConstants.categoryWardrobes,
        icon: Icons.door_sliding,
        imageCount: 0,
        hasRealImages: false,
      ),
      const ProductCategory(
        id: 'kitchens',
        name: AppConstants.categoryKitchens,
        icon: Icons.kitchen,
        imageCount: 0,
        hasRealImages: false,
      ),
      const ProductCategory(
        id: 'beds',
        name: AppConstants.categoryBeds,
        icon: Icons.bed,
        imageCount: 0,
        hasRealImages: false,
      ),
      const ProductCategory(
        id: 'decor',
        name: AppConstants.categoryDecor,
        icon: Icons.local_florist,
        imageCount: 0,
        hasRealImages: false,
      ),
    ];
  }

  /// Get featured products for gallery
  List<Product> getFeaturedProducts() {
    return [
      const Product(
        id: 'chair_dc1698',
        name: 'DC-1698',
        category: 'chairs',
        images: [
          'lib/assets/protacts/chair/DC-1698/S179affd4e2fa487ea1977de1ff1f501dZ.webp',
          'lib/assets/protacts/chair/DC-1698/S2c090dfeb24e4a13907ef887134ae56bd.webp',
        ],
      ),
      const Product(
        id: 'chair_dc1991',
        name: 'DC-1991',
        category: 'chairs',
        images: [
          'lib/assets/protacts/chair/DC-1991/S16b81be81f204fe594a44b0a4d7e64b1n.webp',
        ],
      ),
      const Product(
        id: 'chair_dc2083b',
        name: 'DC-2083B',
        category: 'chairs',
        images: [
          'lib/assets/protacts/chair/DC-2083B/Sbe9fd89ac4654c9697258b99c7ec46f8N.webp',
        ],
      ),
      const Product(
        id: 'chair_marcaroon',
        name: 'Marcaroon Dining Chair',
        category: 'chairs',
        images: [
          'lib/assets/protacts/chair/DC-S195 Marcaroon Dining Chair/S2e71835df1d84f2f90c16ac06e79db4bQ.webp',
        ],
      ),
      const Product(
        id: 'table_tt1355',
        name: 'TT-1355',
        category: 'tables',
        images: [
          'lib/assets/protacts/table/TT-1355/cozoni-frank-side-table-with-magazine-holder-cozoni-us-1_1024x1024.webp',
          'lib/assets/protacts/table/TT-1355/cozoni-frank-side-table-with-magazine-holder-cozoni-us-2_1024x1024.webp',
        ],
      ),
      const Product(
        id: 'chair_wd1439c',
        name: 'WD-1439C',
        category: 'chairs',
        images: [
          'lib/assets/protacts/chair/WD-1439C/S23ce2e4a75ab45239e74e5cf81ebd7c44.webp',
        ],
      ),
      const Product(
        id: 'chair_wd1856',
        name: 'WD-1856',
        category: 'chairs',
        images: [
          'lib/assets/protacts/chair/WD-1856/S0c1e04dd93594ec49b46bae1ca3e9fa1D.webp',
        ],
      ),
      const Product(
        id: 'chair_armchair',
        name: 'WD-S163 Armchair',
        category: 'chairs',
        images: [
          'lib/assets/protacts/chair/WD-S163 Armchair/S0a8c8a3d2fc344fcb03a88c5d3a1a8beG.webp',
        ],
      ),
    ];
  }

  /// Get products by category
  List<Product> getProductsByCategory(String categoryId) {
    final allProducts = getFeaturedProducts();
    return allProducts.where((p) => p.category == categoryId).toList();
  }
}
