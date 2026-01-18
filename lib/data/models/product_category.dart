import 'package:flutter/material.dart';

/// Product category model
class ProductCategory {
  final String id;
  final String name;
  final IconData icon;
  final String? thumbnailPath;
  final int imageCount;
  final bool hasRealImages;

  const ProductCategory({
    required this.id,
    required this.name,
    required this.icon,
    this.thumbnailPath,
    required this.imageCount,
    this.hasRealImages = true,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) {
    return ProductCategory(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: IconData(
        json['iconCodePoint'] as int,
        fontFamily: 'MaterialIcons',
      ),
      thumbnailPath: json['thumbnailPath'] as String?,
      imageCount: json['imageCount'] as int,
      hasRealImages: json['hasRealImages'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'iconCodePoint': icon.codePoint,
      'thumbnailPath': thumbnailPath,
      'imageCount': imageCount,
      'hasRealImages': hasRealImages,
    };
  }

  ProductCategory copyWith({
    String? id,
    String? name,
    IconData? icon,
    String? thumbnailPath,
    int? imageCount,
    bool? hasRealImages,
  }) {
    return ProductCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      imageCount: imageCount ?? this.imageCount,
      hasRealImages: hasRealImages ?? this.hasRealImages,
    );
  }
}
