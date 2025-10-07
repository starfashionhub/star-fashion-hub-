class WishlistModel {
  final bool status;
  final String message;
  final List<WishlistItem> data;

  WishlistModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory WishlistModel.fromJson(Map<String, dynamic> json) {
    return WishlistModel(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List)
          .map((item) => WishlistItem.fromJson(item))
          .toList(),
    );
  }
}

class WishlistItem {
  final int id;
  final int userId;
  final int productId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Product product;

  WishlistItem({
    required this.id,
    required this.userId,
    required this.productId,
    required this.createdAt,
    required this.updatedAt,
    required this.product,
  });

  factory WishlistItem.fromJson(Map<String, dynamic> json) {
    return WishlistItem(
      id: json['id'],
      userId: json['user_id'],
      productId: json['product_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      product: Product.fromJson(json['product']),
    );
  }
}

class Product {
  final int id;
  final String name;
  final String slug;
  final String description;
  final int categoryId;
  final String price;
  final String discountPrice;
  final int stock;
  final List<String> sizeOptions;
  final List<String> colorOptions;
  final String mainImage;
  final String status;
  final bool featured;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.categoryId,
    required this.price,
    required this.discountPrice,
    required this.stock,
    required this.sizeOptions,
    required this.colorOptions,
    required this.mainImage,
    required this.status,
    required this.featured,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      categoryId: json['category_id'],
      price: json['price'],
      discountPrice: json['discount_price'],
      stock: json['stock'],
      sizeOptions: List<String>.from(json['size_options']),
      colorOptions: List<String>.from(json['color_options']),
      mainImage: json['main_image'],
      status: json['status'],
      featured: json['featured'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}