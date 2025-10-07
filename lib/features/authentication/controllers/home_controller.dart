import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:try001/features/authentication/models/home_model.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

class HomeController extends GetxController {
  // 🔁 Reactive Lists
  RxList<BannerModel> banners = <BannerModel>[].obs;
  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  RxList<ProductModel> products = <ProductModel>[].obs;

  // 📌 Carousel Index
  RxInt carousalCurrentIndex = 0.obs;

  // 🚦 Loading Indicator
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData(); // Fetch on startup
  }

  /// 🟡 Carousel dot indicator update
  void updatePageIndicator(int index) => carousalCurrentIndex.value = index;

  /// 🔥 API Call to fetch home data
  Future<void> fetchHomeData() async {
    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse("https://starfashion.sathwarainfotech.com/api/home"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization':'Bearer 67|McgEZSO73ry3Gygbmh4SfoAWUUInk4fIPjSjvDeMf6294a32',
        },
      );


      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final data = decoded['data']; // ✅ corrected: nested inside 'data'

        print('Decoded: $decoded');
        print('Data section: ${decoded['data']}');
        print('Banners: ${decoded['data']['banners']}');

        // 🖼 Banners
        if (data['banners'] != null && data['banners'] is List) {
          banners.value = List<BannerModel>.from(
            data['banners'].map((item) => BannerModel.fromJson(item)),
          );
        }

        // 🧭 Categories
        if (data['categories'] != null && data['categories'] is List) {
          categories.value = List<CategoryModel>.from(
            data['categories'].map((item) => CategoryModel.fromJson(item)),
          );
        }

        // 🛍 Products
        if (data['products'] != null && data['products'] is List) {
          products.value = List<ProductModel>.from(
            data['products'].map((item) => ProductModel.fromJson(item)),
          );
        }

      } else {
        Get.snackbar("Error", "Failed to load home data (${response.statusCode})");
      }
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }
}