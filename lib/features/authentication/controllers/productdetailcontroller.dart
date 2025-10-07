import 'package:flutter/material.dart';

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../features/authentication/models/product_detail_model.dart';

class ProductDetailController extends GetxController {
  Rx<ProductDetailModel?> product = Rx<ProductDetailModel?>(null);
  RxBool isLoading = false.obs;

  /// Fetch detailed product info by product ID
  Future<void> fetchProductDetail(int productId) async {
    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse("https://starfashion.sathwarainfotech.com/api/products/$productId"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer 67|McgEZSO73ry3Gygbmh4SfoAWUUInk4fIPjSjvDeMf6294a32',
        },
      );

      print("Product detail response: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final data = decoded['data'];

        product.value = ProductDetailModel.fromJson(data);
      } else {
        Get.snackbar("Error", "Failed to fetch product details (${response.statusCode})");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }
}