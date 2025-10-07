import 'dart:convert';

class CartResponse {
  final bool status;
  final String message;
  final CartData data;

  CartResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) => CartResponse(
    status: json['status'],
    message: json['message'],
    data: CartData.fromJson(json['data']),
  );
}

class CartData {
  final int userId;
  int productId;
  int quantity;
  final String updatedAt;
  final String createdAt;
  final int id;
  final Product product;

  CartData({
    required this.userId,
    required this.productId,
    required this.quantity,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
    required this.product,
  });

  factory CartData.fromJson(Map<String, dynamic> json) => CartData(
    userId: json['user_id'],
    productId: json['product_id'],
    quantity: json['quantity'],
    updatedAt: json['updated_at'],
    createdAt: json['created_at'],
    id: json['id'],
    product: Product.fromJson(json['product']),
  );

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'product_id': productId,
    'quantity': quantity,
    'updated_at': updatedAt,
    'created_at': createdAt,
    'id': id,
    'product': product.toJson(),
  };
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
  final String createdAt;
  final String updatedAt;
  final dynamic deletedAt;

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
    this.deletedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    slug: json['slug'],
    description: json['description'],
    categoryId: json['category_id'],
    price: json['price'],
    discountPrice: json['discount_price'],
    stock: json['stock'],
    sizeOptions: (() {
      try {
        final raw = json['size_options'];
        if (raw is String) {
          final decoded = jsonDecode(raw);
          return decoded is List
              ? decoded.map((e) => e.toString()).toList()
              : <String>[];
        } else if (raw is List) {
          return raw.map((e) => e.toString()).toList();
        }
        return <String>[];
      } catch (e) {
        return <String>[];
      }
    })(),
    colorOptions: (() {
      try {
        final raw = json['color_options'];
        if (raw is String) {
          final decoded = jsonDecode(raw);
          return decoded is List
              ? decoded.map((e) => e.toString()).toList()
              : <String>[];
        } else if (raw is List) {
          return raw.map((e) => e.toString()).toList();
        }
        return <String>[];
      } catch (e) {
        return <String>[];
      }
    })(),
    mainImage: json['main_image'],
    status: json['status'],
    featured: json['featured'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
    deletedAt: json['deleted_at'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'slug': slug,
    'description': description,
    'category_id': categoryId,
    'price': price,
    'discount_price': discountPrice,
    'stock': stock,
    'size_options': sizeOptions,
    'color_options': colorOptions,
    'main_image': mainImage,
    'status': status,
    'featured': featured,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'deleted_at': deletedAt,
  };
}


