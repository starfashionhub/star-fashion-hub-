import 'package:try001/features/authentication/models/category_model.dart';

class ProductModel {
  final int? id;
  final String? name;
  final String? slug;
  final String? description;
  final int? categoryId;
  final double? price;
  final double? discountPrice;
  final int? stock;
  final List<String>? sizeOptions;
  final List<String>? colorOptions;
  final String? mainImage;
  final String? status;
  final bool? featured;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final CategoryModel? category;

  ProductModel({
    this.id,
    this.name,
    this.slug,
    this.description,
    this.categoryId,
    this.price,
    this.discountPrice,
    this.stock,
    this.sizeOptions,
    this.colorOptions,
    this.mainImage,
    this.status,
    this.featured,
    this.createdAt,
    this.updatedAt,
    this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      categoryId: json['category_id'],
      price: json['price'] != null ? double.parse(json['price'].toString()) : null,
      discountPrice: json['discount_price'] != null ? double.parse(json['discount_price'].toString()) : null,
      stock: json['stock'],
      sizeOptions: json['size_options'] != null ? List<String>.from(json['size_options']) : null,
      colorOptions: json['color_options'] != null ? List<String>.from(json['color_options']) : null,
      mainImage: json['main_image'],
      status: json['status'],
      featured: json['featured'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      category: json['category'] != null ? CategoryModel.fromJson(json['category']) : null,
    );
  }
}