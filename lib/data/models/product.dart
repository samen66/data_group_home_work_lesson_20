/// Product model representing a furniture item
class Product {
  final String id;
  final String name;
  final String category;
  final List<String> images;
  final String? description;
  final double? price;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.images,
    this.description,
    this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      images: (json['images'] as List<dynamic>).cast<String>(),
      description: json['description'] as String?,
      price: json['price'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'images': images,
      'description': description,
      'price': price,
    };
  }

  Product copyWith({
    String? id,
    String? name,
    String? category,
    List<String>? images,
    String? description,
    double? price,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      images: images ?? this.images,
      description: description ?? this.description,
      price: price ?? this.price,
    );
  }
}
