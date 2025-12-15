import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/product_model.dart';
import 'package:product_test_api/data/repository/product_repo.dart';

class ProductDetailController extends GetxController {
  ProductDetailController({required this.productRepo});

  final ProductRepo productRepo;

  Products? product;


  @override
  void onInit() {
    super.onInit();

   if(Get.arguments != null){
     product = Get.arguments['product'];
     getProductDetail(product?.id ?? 0);
   }


    }

  Future<void> getProductDetail(int id) async {
    try {
      product = await productRepo.getProductDetail(id);
      update();
      debugPrint("Fetched Product Name: ${product?.title}");
    } catch (e) {
      debugPrint("Error fetching product detail: $e");
    }
  }
}
