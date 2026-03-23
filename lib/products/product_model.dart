class Product {
  final String id;
  final String name;
  final String categoryId;
  final String categoryName;
  final String foodItemId;
  final String foodItemName;
  final double price;
  final String imageUrl;
  final bool available;
  final double discount;
  final bool isBestseller;
  final int stock;

  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.categoryName,
    required this.foodItemId,
    required this.foodItemName,
    required this.price,
    required this.imageUrl,
    required this.available,
    required this.discount,
    required this.isBestseller,
    required this.stock,
  });

  Product copyWith({
    String? id,
    String? name,
    String? categoryId,
    String? categoryName,
    String? foodItemId,
    String? foodItemName,
    double? price,
    String? imageUrl,
    bool? available,
    double? discount,
    bool? isBestseller,
    int? stock,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      foodItemId: foodItemId ?? this.foodItemId,
      foodItemName: foodItemName ?? this.foodItemName,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      available: available ?? this.available,
      discount: discount ?? this.discount,
      isBestseller: isBestseller ?? this.isBestseller,
      stock: stock ?? this.stock,
    );
  }
}

