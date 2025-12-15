import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/cart/carts_detail_screen/controller/cart_detail_controller.dart';
import 'package:product_test_api/view/screens/cart/carts_detail_screen/widget/cart_detail_row_widget.dart';

class CartDetailScreen extends StatelessWidget {
  const CartDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartDetailController>(
      init: CartDetailController(cartRepo: Get.find()),
      builder: (controller) {
        final carts = controller.carts!;
        return Scaffold(
          appBar: AppBar(
            title: const Text("Cart Detail",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            centerTitle: true,
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: carts.products?.length ?? 0,
                  itemBuilder: (context, index) {
                    final product = carts.products![index];
                    return CartDetailRowWidget(productItem: product, controller: controller, carts: controller.carts!,);
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Products: ${carts.totalProducts}",
                          style: poppinsW500.copyWith(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                        Gap(4),
                        Text(
                          "Qty: ${carts.totalQuantity}",
                          style: poppinsW500.copyWith(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Total: ₹${carts.total?.toStringAsFixed(2)}",
                          style:poppinsW700.copyWith(

                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                        Gap(4),
                        Text(
                          "Pay: ₹${carts.discountedTotal?.toStringAsFixed(2)}",
                          style: poppinsW700.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
              ,
            ],
          ),
        );
      },
    );
  }
}

