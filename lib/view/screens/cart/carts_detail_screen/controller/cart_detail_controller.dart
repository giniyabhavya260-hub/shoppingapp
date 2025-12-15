
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/cart_model.dart';
import 'package:product_test_api/data/repository/cart_repo.dart';

class CartDetailController extends GetxController {

  CartDetailController({required this.cartRepo});

  final CartRepo cartRepo;

  Carts? carts;
  CartModel? cartModel;


  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      carts = Get.arguments['cartDetail'];
      getCartsDetail(carts?.id ?? 0);
    }
  }

  Future<void> getCartsDetail(int id) async {
    try {
      carts = await cartRepo.getCartsDetail(id);
      update();
      debugPrint("Fetched Product Name: ${carts?.id}");
    } catch (e) {
      debugPrint("Error fetching product detail: $e");
    }
  }

  Future<void> updateCartQuantity(int productId, int quantity) async {
    if (carts == null) return;

    try {
        await cartRepo.updateCartQuantity(
          cartId: carts!.id ?? 0,
          productId: productId,
          quantity: quantity,
        );

      final index = carts!.products?.indexWhere((p) => p.id == productId);

      if (index != null && index != -1) {
        final product = carts!.products![index];


        product.quantity = quantity;


        product.discountedTotal = _calculateDiscountedTotal(product);
      }


      _recalculateCartTotals();

      update();
    } catch (e) {
      debugPrint("Error updating cart: $e");
    }
  }


  double _calculateDiscountedTotal(Product product) {
    final price = product.price ?? 0;
    final qty = product.quantity ?? 1;
    final discount = product.discountPercentage ?? 0;

    final total = price * qty;
    return total - (total * discount / 100);
  }


  void _recalculateCartTotals() {
    if (carts == null) return;

    double total = 0;
    double pay = 0;

    for (var p in carts!.products ?? []) {
      final price = p.price ?? 0;
      final qty = p.quantity ?? 1;
      final discount = p.discountPercentage ?? 0;

      final itemTotal = price * qty;
      final itemDiscounted = itemTotal - (itemTotal * discount / 100);

      total += itemTotal;
      pay += itemDiscounted;
    }

    carts!.total = total.toInt() as double?;
    carts!.discountedTotal = pay.toInt() as double?;
  }




}


