import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/product_model.dart';
import 'package:product_test_api/data/repository/product_repo.dart';

class ProductController extends GetxController {
  ProductController({required this.productRepo});
  final ProductRepo productRepo;

  List<Products> productList = [];

  Products? products;
  List<Products> filteredProducts = [];
  List<String> categories =["All","beauty","fragrances","furniture","groceries"];
  String selectedCategory = "All";
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  Future<void> getProducts() async {
    try {
      isLoading = true;
      update();
      productList = await productRepo.fetchProducts();
      filteredProducts =productList;
    } catch (e) {
      debugPrint("Error fetching products: $e");
    } finally {
      isLoading = false;
      update();
    }
  }


  void filterByCategory(String category) {
    selectedCategory = category;
    if (category == "All") {
      filteredProducts = productList;
    } else {
      filteredProducts = productList
          .where((p) => p.category?.toLowerCase() == category.toLowerCase())
          .toList();
    }
    update();
  }
}
