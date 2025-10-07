import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:try001/common/orders/order_list_items.dart';
import 'package:try001/features/authentication/models/cart_model.dart';
import 'package:try001/features/authentication/models/order_model.dart';

class OrderController extends GetxController {
  RxList<OrderData> orderList = <OrderData>[].obs;
  RxBool isLoading = false.obs;

  final String baseUrl = "https://starfashion.sathwarainfotech.com/api/order";
  final String token = "Bearer 67|McgEZSO73ry3Gygbmh4SfoAWUUInk4fIPjSjvDeMf6294a32";

  Future<void> fetchOrders() async {
    isLoading.value = true;

    try {
      final response = await http.get(
        Uri.parse("$baseUrl/list"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': token,
        },
      );

      final jsonData = jsonDecode(response.body);

      if (response.statusCode == 200 && jsonData['status'] == true) {
        List<OrderData> orders = List<OrderData>.from(
          jsonData['data'].map((x) => OrderData.fromJson(x)),
        );
        orderList.assignAll(orders);
        Get.snackbar("Success", "Orders loaded successfully");
      } else {
        Get.snackbar("Error", jsonData['message'] ?? "Failed to load orders");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void addOrder(OrderData newOrder) {
    print("✅ Adding order: ${newOrder.id}");
    orderList.insert(0, newOrder);
    Get.snackbar("Order Placed", "New order added to list");
  }

  Future<bool> placeOrderFromCart({
    required List<CartData> cartItems,
    required String paymentMethod,
    required String shippingAddress,
  }) async {
    isLoading.value = true;

    try {
      // 🧮 Prepare items for API
      final items = cartItems.map((item) => {
        "product_id": item.productId,
        "quantity": item.quantity,
        "price": item.product.discountPrice,
      }).toList();

      // 💰 Calculate total amount
      final totalAmount = cartItems.fold<double>(
        0.0,
            (sum, item) => sum + double.parse(item.product.discountPrice),
      ).toStringAsFixed(2);

      // 📦 Prepare request body
      final body = jsonEncode({
        "status": "pending",
        "total_amount": totalAmount,
        "payment_method": paymentMethod,
        "shipping_address": shippingAddress,
        "items": items,
      });

      // 🌐 Send POST request
      final response = await http.post(
        Uri.parse("https://starfashion.sathwarainfotech.com/api/checkout"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': token,
        },
        body: body,
      );

      final json = jsonDecode(response.body);
      print("Order Response: $json"); // ✅ Debug print

      if (response.statusCode == 201 && json['status'] == true && json['data'] != null) {
        final newOrder = OrderData.fromJson(json['data']['order']);

       addOrder(newOrder);
        Get.snackbar("Order Placed", "Order #${newOrder.id} confirmed");

        // ✅ Add this line to navigate
        Get.to(() => const OrderListItems(), arguments: {"fromCheckout": true});
      }
        return true;

    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}