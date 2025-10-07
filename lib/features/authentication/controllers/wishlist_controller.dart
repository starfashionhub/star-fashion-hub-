import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:try001/features/authentication/models/wishlist_model.dart';

class WishlistController extends GetxController {
  var wishlistItems = <WishlistItem>[].obs;
  var isLoading = false.obs;

  final String _baseUrl = 'https://starfashion.sathwarainfotech.com/api/wishlist';
  final String _token = '67|McgEZSO73ry3Gygbmh4SfoAWUUInk4fIPjSjvDeMf6294a32';

  @override
  void onInit() {
    fetchWishlist();
    super.onInit();
  }

  Future<void> fetchWishlist() async {
    isLoading(true);
    try {
      final response = await http.get(
        Uri.parse(_baseUrl),
        headers: {
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        final body = json.decode(response.body);

        if (body['status'] == true && body['data'] is List) {
          final items = (body['data'] as List)
              .map((item) => WishlistItem.fromJson(item))
              .toList();
          wishlistItems.assignAll(items);
        } else {
          Get.snackbar("Empty", "Wishlist is empty or invalid response");
        }
      } else {
        Get.snackbar("Error", "Failed to retrieve wishlist (${response.statusCode})");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> addToWishlist(int productId) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: jsonEncode({
          'product_id': productId,
        }),
      );

      final body = json.decode(response.body);

      if (response.statusCode == 200 && body['status'] == true) {
        Get.snackbar("Success", body['message']);
        await fetchWishlist();
      } else {
        Get.snackbar("Failed", body['message'] ?? "Could not add to wishlist");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    }
  }

  /// ✅ Toggle wishlist based on product ID
  void toggleWishlist(int productId) {
    final exists = wishlistItems.any((item) => item.product.id == productId);
    if (exists) {
      wishlistItems.removeWhere((item) => item.product.id == productId);
      // Optionally call remove API here
    } else {
      addToWishlist(productId);
    }
  }

  /// ✅ Check if item is in wishlist
  bool isInWishlist(int productId) {
    return wishlistItems.any((item) => item.product.id == productId);
  }
}