import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../features/authentication/models/category_model.dart';

class CategoryController extends GetxController {
  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse("https://starfashion.sathwarainfotech.com/api/categories"),
      );

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        categories.value =
            data.map((json) => CategoryModel.fromJson(json)).toList();
      } else {
        Get.snackbar("Error", "Failed to load categories.");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }
}