

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/cart_model.dart';
import 'package:product_test_api/helper/style.dart';

class CartRowWidget extends StatelessWidget {
  const CartRowWidget({super.key, required this.carts,required this.onTap});

  final Function(Carts) onTap;
  final Carts carts;
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: ()=> onTap.call(carts),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Cart ID: ${carts.id ?? ''}",
                style: poppinsW700.copyWith(fontWeight: FontWeight.bold, fontSize: 16)),
             Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total Products: ${carts.totalProducts ?? 0}"),
                Text("Total Quantity: ${carts.totalQuantity ?? 0}"),
              ],
            ),
             Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total: ₹${carts.total?.toStringAsFixed(2) ?? '0'}"),
                Text(
                  "Discounted: ₹${carts.discountedTotal?.toStringAsFixed(2) ?? '0'}",
                  style: poppinsW700.copyWith(color: Colors.green),
                ),
              ],
            ),
          ],
        ).paddingAll(16.0)
      ),
    );
  }
}
