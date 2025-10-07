import 'package:try001/features/authentication/models/product_model.dart';
import 'package:try001/features/authentication/models/wishlist_model.dart';

ProductModel convertToProduct(WishlistItem item) {
  final p = item.product;
  return ProductModel(
    id: p.id,
    name: p.name,
    mainImage: p.mainImage,
    price: double.tryParse(p.discountPrice) ?? double.tryParse(p.price) ?? 0.0,
    // Add more fields if needed
  );
}