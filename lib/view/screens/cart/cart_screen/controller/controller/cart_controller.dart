import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/cart_model.dart';
import 'package:product_test_api/data/models/product_model.dart';
import 'package:product_test_api/data/repository/cart_repo.dart';

class CartController extends GetxController {
  CartController({required this.cartRepo});
  final CartRepo cartRepo;

  bool isLoading = false;

  List<Carts> cartList = [];
Products? products;

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null) {

      products = Get.arguments['productCart'];
    }
    getCarts();

    if (products != null) {
      addProductToCart(products!);
    }


  }

  Future<void> getCarts() async {
    try {
      isLoading = true;

      update();
      cartList = await cartRepo.fetchCart();

    } catch (e) {
      debugPrint("Error fetching products: $e");

    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> addProductToCart(Products product) async {
    try {
      final cart = await cartRepo.addCart({
        "userId": 1,
        "products": [
          {
            "productId": product.id,
            "quantity": 1,
          }
        ]
      });

      if (cart) {
        await getCarts();
        Get.snackbar("Success", "Product added to cart",colorText:Colors.black,);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
