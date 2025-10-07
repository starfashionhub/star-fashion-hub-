import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:http/http.dart" as http;

class ForgotPasswordController extends GetxController {
  final RxBool isLoading = false.obs;

  /// Method to call the forgot password API using GET request
  Future<void> sendResetLink(String email) async {
    isLoading.value = true;
    final Uri apiUrl = Uri.parse('https://your-api.com/reset-password?email=$email');

    try {
      final response = await http.get(apiUrl);

      if (response.statusCode == 200) {
        Get.snackbar('Success', 'Reset link sent successfully!');
        // You can trigger navigation from here or let UI handle it.
      } else {
        Get.snackbar('Error', 'Failed to send reset link.');
      }
    } catch (e) {
      Get.snackbar('Exception', 'Something went wrong: $e');
    } finally {
      isLoading.value = false;
    }
  }
}