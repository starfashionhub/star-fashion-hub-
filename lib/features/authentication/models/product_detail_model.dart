class ProductDetailModel {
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
  final Category category;
  final List<ProductImage> productImages;

  ProductDetailModel({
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
    required this.deletedAt,
    required this.category,
    required this.productImages,
  });

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailModel(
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
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
      category: Category.fromJson(json['category']),
      productImages: List<ProductImage>.from(
        json['product_images'].map((img) => ProductImage.fromJson(img)),
      ),
    );
  }
}

class Category {
  final int id;
  final String name;
  final String imageUrl;
  final String createdAt;
  final String updatedAt;

  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class ProductImage {
  final int id;
  final int productId;
  final String imageUrl;
  final String createdAt;
  final String updatedAt;
  final dynamic deletedAt;

  ProductImage({
    required this.id,
    required this.productId,
    required this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'],
      productId: json['product_id'],
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
    );
  }
}