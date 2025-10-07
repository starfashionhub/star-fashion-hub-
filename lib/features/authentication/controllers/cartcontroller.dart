import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:try001/features/authentication/models/cart_model.dart';

class CartController extends GetxController {
  var isLoading = false.obs;
  var cartItems = <CartData>[].obs;
  RxMap<int, int> quantities = <int, int>{}.obs;

  void incrementQuantity(int productId) {
    quantities[productId] = (quantities[productId] ?? 0) + 1;
  }

  void decrementQuantity(int productId) {
    if ((quantities[productId] ?? 0) > 1) {
      quantities[productId] = quantities[productId]! - 1;
    }
  }

  double get totalAmount {
    double total = 0.0;
    for (var item in cartItems) {
      final qty = quantities[item.productId] ?? item.quantity;
      final price = (item.product.discountPrice is String)
          ? double.tryParse(item.product.discountPrice) ?? 0
          : (item.product.discountPrice as num).toDouble();
      total += price * qty;
    }
    return total;
  }

  Future<void> getCartItems() async {
    isLoading.value = true;
    final url = Uri.parse("https://starfashion.sathwarainfotech.com/api/cart/list");
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer 67|McgEZSO73ry3Gygbmh4SfoAWUUInk4fIPjSjvDeMf6294a32',
    };

    try {
      final response = await http.get(url, headers: headers);
      final json = jsonDecode(response.body);

      if (response.statusCode == 200 && json['status'] == true) {
        final List<dynamic> cartList = json['data'];
        final items = cartList.map((e) => CartData.fromJson(e)).toList();
        cartItems.assignAll(items);

        // Sync local quantities
        for (var item in cartItems) {
          quantities[item.productId] = item.quantity;
        }
      } else {
        Get.snackbar("Error", json['message'] ?? "Failed to load cart items");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addToCartAPI({
    required int productId,
    required int quantity,
  }) async {
    isLoading.value = true;

    final url = Uri.parse("https://starfashion.sathwarainfotech.com/api/cart/add");
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer 67|McgEZSO73ry3Gygbmh4SfoAWUUInk4fIPjSjvDeMf6294a32',
    };
    final body = jsonEncode({
      'product_id': productId,
      'quantity': quantity,
    });

    try {
      final response = await http.post(url, headers: headers, body: body);
      final json = jsonDecode(response.body);

      if (response.statusCode == 200 && json['status'] == true) {
        final cartResponse = CartResponse.fromJson(json);
        final newItem = cartResponse.data;

        final index = cartItems.indexWhere((e) => e.productId == newItem.productId);
        if (index >= 0) {
          // 🔥 Merge quantities instead of overwrite
          cartItems[index].quantity += quantity;
        } else {
          newItem.quantity = quantity;
          cartItems.add(newItem);
        }

        // ✅ Update local quantities map also
        quantities[productId] = cartItems[index >= 0 ? index : cartItems.length - 1].quantity;

        Get.snackbar("Success", cartResponse.message);
        return true;
      } else {
        Get.snackbar("Error", json['message'] ?? "Failed to add item");
        return false;
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
