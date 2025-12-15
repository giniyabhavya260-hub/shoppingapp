import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/cart_model.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/routes/route_helpers.dart';
import 'package:product_test_api/view/screens/cart/cart_screen/controller/controller/cart_controller.dart';
import 'package:product_test_api/view/screens/cart/cart_screen/widget/cart_row_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
     return GetBuilder<CartController>(
       init: CartController(cartRepo: Get.find()),
      builder: (CartController controller) {
        if (controller.isLoading) {
          return  Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          appBar: AppBar(title: Text('Carts',style: poppinsW700.copyWith(fontSize: 20),),
          centerTitle: true,
          ),
          body: ListView.builder(
            itemCount: controller.cartList.length,
            itemBuilder: (context, index) {
              return CartRowWidget(carts: controller.cartList[index],
                onTap: (Carts cartsDetail) {
                Get.toNamed(RouteHelpers.cartDetailScreen, arguments: {'cartDetail':cartsDetail});
                },);

            },
          ),
        );
      },
    );

  }
}
