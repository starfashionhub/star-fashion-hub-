class OrderData {
  int id;
  int userId;
  String status;
  String totalAmount;
  String paymentMethod;
  String shippingAddress;
  String createdAt;
  String updatedAt;
  List<OrderItem> items;

  OrderData({
    required this.id,
    required this.userId,
    required this.status,
    required this.totalAmount,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.createdAt,
    required this.updatedAt,
    required this.items,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) => OrderData(
    id: json["id"],
    userId: json["user_id"],
    status: json["status"],
    totalAmount: json["total_amount"],
    paymentMethod: json["payment_method"],
    shippingAddress: json["shipping_address"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    items: List<OrderItem>.from(json["items"].map((x) => OrderItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "status": status,
    "total_amount": totalAmount,
    "payment_method": paymentMethod,
    "shipping_address": shippingAddress,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "items": items.map((x) => x.toJson()).toList(),
  };
}

class OrderItem {
  int id;
  int orderId;
  int productId;
  int quantity;
  String price;
  String createdAt;
  String updatedAt;
  Product? product;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
    this.product,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    id: json["id"],
    orderId: json["order_id"],
    productId: json["product_id"],
    quantity: json["quantity"],
    price: json["price"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    product: json["product"] != null ? Product.fromJson(json["product"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "product_id": productId,
    "quantity": quantity,
    "price": price,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "product": product?.toJson(),
  };
}

class Product {
  int id;
  String name;
  String slug;
  String description;
  int categoryId;
  String price;
  String discountPrice;
  int stock;
  List<String> sizeOptions;
  List<String> colorOptions;
  String mainImage;
  String status;
  bool featured;
  String createdAt;
  String updatedAt;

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

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    description: json["description"],
    categoryId: json["category_id"],
    price: json["price"],
    discountPrice: json["discount_price"],
    stock: json["stock"],
    sizeOptions: List<String>.from(json["size_options"]),
    colorOptions: List<String>.from(json["color_options"]),
    mainImage: json["main_image"],
    status: json["status"],
    featured: json["featured"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "description": description,
    "category_id": categoryId,
    "price": price,
    "discount_price": discountPrice,
    "stock": stock,
    "size_options": sizeOptions,
    "color_options": colorOptions,
    "main_image": mainImage,
    "status": status,
    "featured": featured,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}