import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProductController extends GetxController {
  var products = [].obs;
  var isLoading = true.obs;

  get currentIndex => null;

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading(true);
      var url = Uri.parse("https://fakestoreapi.com/products");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        products.value = json.decode(response.body);
      } else {
        Get.snackbar("Error", "โหลดข้อมูลไม่สำเร็จ");
      }
    } finally {
      isLoading(false);
    }
  }
}
