import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../features/authentication/models/product_model.dart';

class ProductController extends GetxController {
  RxList<ProductModel> products = <ProductModel>[].obs;
  RxBool isLoading = false.obs;

  /// Fetch products by category
  Future<void> fetchProducts(int categoryId) async {
    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse("https://starfashion.sathwarainfotech.com/api/products?category_id=$categoryId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer 67|McgEZSO73ry3Gygbmh4SfoAWUUInk4fIPjSjvDeMf6294a32',
        },
      );

      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final data = decoded['data'];
        final productList = data['data']; // ✅ Correct path to product list

        if (productList != null && productList is List) {
          products.value = List<ProductModel>.from(
            productList.map((item) => ProductModel.fromJson(item)),
          );
        } else {
          products.clear(); // ⛔️ no products returned or invalid format
          Get.snackbar("Info", "No products found in the response");
        }
      } else {
        Get.snackbar("Error", "Failed to fetch products (${response.statusCode})");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }
}