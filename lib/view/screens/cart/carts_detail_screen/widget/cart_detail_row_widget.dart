import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:product_test_api/data/models/cart_model.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/cart/carts_detail_screen/controller/cart_detail_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CartDetailRowWidget extends StatelessWidget {
  const CartDetailRowWidget({
    super.key,
    required this.productItem,
    required this.controller
    , required this.carts,

  });
final CartDetailController controller;
  final Product productItem;
 final Carts carts;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Column(
              children: [
                CachedNetworkImage(
                  imageUrl: productItem.thumbnail ?? '',
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey.shade200,
                    child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2)),
                  ),
                  errorWidget: (context, url, error) =>
                  const Icon(Icons.error, color: Colors.red),
                ),
            Row(
          children: [
            IconButton(
              onPressed: () {
                if ((productItem.quantity ?? 1) > 1) {
                  controller.updateCartQuantity(
                    productItem.id ?? 0,
                    (productItem.quantity ?? 1) - 1,
                  );
                }
              },
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text("${productItem.quantity ?? 1}"),
            IconButton(
              onPressed: () {
                controller.updateCartQuantity(
                  productItem.id ?? 0,
                  (productItem.quantity ?? 1) + 1,
                );
              },
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        )

        ],
            ),
          Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(productItem.title ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: poppinsW700.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black)),
                  Gap(6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text("₹${productItem.price?.toStringAsFixed(2)}",
                            style: poppinsW600.copyWith(
                                fontSize: 15,
                                color: Colors.black87)),
                      ),
                    ],
                  ),
                  Gap(4),
                  Row(
                    children: [
                      Text(
                        "Save ${productItem.discountPercentage?.toStringAsFixed(0)}%",
                        style: poppinsW500.copyWith(
                            color: Colors.redAccent,
                            ),
                      ),
                 Gap(8),

                    ],
                  ),
                  Text(
                    "Now: ₹${productItem.discountedTotal?.toStringAsFixed(2)}",
                    style: poppinsW700.copyWith(
                        color: Colors.green,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

