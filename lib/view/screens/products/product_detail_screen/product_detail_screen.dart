import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/routes/route_helpers.dart';
import 'package:product_test_api/view/screens/products/product_detail_screen/controller/product_detail_controller.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductDetailController>(
      init: ProductDetailController(productRepo: Get.find()),
      builder: (controller) {
        final product = controller.product;
        if (product == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Product Detail'),
            backgroundColor: Colors.orange,
            centerTitle: true,
            elevation: 0,
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image Carousel
                Stack(
                  children: [
                    SizedBox(
                      height: 300,
                      child: PageView.builder(
                        itemCount: product.images!.length,
                        onPageChanged: (index) {
                          setState(() => _currentImageIndex = index);
                        },
                        itemBuilder: (context, index) {
                          return CachedNetworkImage(
                            imageUrl: product.images![index],
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                            errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                          );
                        },
                      ),
                    ),
                    // Dot indicators
                    Positioned(
                      bottom: 10,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(product.images!.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentImageIndex == index ? 12 : 8,
                            height: _currentImageIndex == index ? 12 : 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentImageIndex == index
                                  ? Colors.orange
                                  : Colors.grey[300],
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
                const Gap(16),

                // Product Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    product.title ?? "",
                    style: poppinsW700.copyWith(fontSize: 26),
                  ),
                ),
                const Gap(8),

                // Price & Discount Badge
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (product.discountPercentage != null &&
                          product.discountPercentage! > 0)
                        Text(
                          "\$${product.price?.toStringAsFixed(2) ?? ''}",
                          style:poppinsW700.copyWith(
                            fontSize: 16,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      if (product.discountPercentage != null &&
                          product.discountPercentage! > 0)
                        const Gap(8),
                      Text(
                        "\$${product.price != null && product.discountPercentage != null ? (product.price! * (1 - product.discountPercentage! / 100)).toStringAsFixed(2) : product.price?.toStringAsFixed(2) ?? ''}",
                        style: poppinsW700.copyWith(
                          fontSize: 22,
                          color: Colors.green[700],
                        ),
                      ),
                      const Gap(12),
                      if (product.discountPercentage != null &&
                          product.discountPercentage! > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.red[100],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "${product.discountPercentage}% OFF",
                            style: poppinsW700.copyWith(
                                color: Colors.red[800], fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                ),
                const Gap(12),

                // Rating Stars
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange[400], size: 20),
                      const Gap(4),
                      Text(
                        "${product.rating ?? 0} / 5",
                        style: poppinsW700.copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const Gap(16),

                // Description Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        product.description ?? "",
                        style: poppinsW400.copyWith(fontSize: 16),
                      ),
                    ),
                  ),
                ),
                const Gap(16),

                // Product Info Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _infoCard(Icons.category, "Category", product.category),
                      _infoCard(Icons.store, "Brand", product.brand),
                      _infoCard(Icons.code, "SKU", product.sku),
                      _infoCard(Icons.monitor_weight, "Weight",
                          product.weight != null ? "${product.weight}g" : null),
                      _infoCard(Icons.straighten, "Dimensions",
                          product.dimensions != null
                              ? "${product.dimensions!.width} x ${product.dimensions!.height} x ${product.dimensions!.depth}"
                              : null),
                      _infoCard(Icons.verified, "Warranty",
                          product.warrantyInformation),
                      _infoCard(Icons.local_shipping, "Shipping",
                          product.shippingInformation),
                      _infoCard(Icons.storage, "Stock", product.stock?.toString()),
                      _infoCard(Icons.check_circle, "Availability",
                          product.availabilityStatus),
                    ],
                  ),
                ),
                const Gap(16),

                // Reviews Section
                if (product.reviews != null && product.reviews!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Reviews",
                            style: poppinsW700.copyWith(fontSize: 18)),
                        const Gap(8),
                        ...product.reviews!.map((review) => Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  review.reviewerName ?? "",
                                  style: poppinsW700,
                                ),
                                const Gap(4),
                                Text(review.comment ?? ""),
                                const Gap(4),
                                Row(
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 16),
                                    const Gap(4),
                                    Text(
                                      "${review.rating ?? '-'} / 5",
                                      style: poppinsW700
                                          .copyWith(color: Colors.orange),
                                    ),
                                  ],
                                ),
                                if (review.date != null)
                                  Text(
                                    "Date: ${review.date}",
                                    style: poppinsW400.copyWith(
                                        fontSize: 12, color: Colors.grey),
                                  )
                              ],
                            ),
                          ),
                        ))
                      ],
                    ),
                  ),
                const Gap(16),


                if (product.returnPolicy != null)
                  Text("Return Policy: ${product.returnPolicy}",
                      style:poppinsW700.copyWith(fontWeight: FontWeight.bold)),
                Gap(16), if (product.meta?.qrCode != null)
                  Center( child: CachedNetworkImage( imageUrl: product.meta!.qrCode!,
                    height: 120,
                    width: 120, fit:
                    BoxFit.cover,
                    imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12), ),
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) => const
                    Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                    const Icon(Icons.error), ) ),
                Card( elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding( padding:
                  const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [ Text("Meta Information",
                          style: poppinsW700.copyWith(fontSize: 16,
                              fontWeight: FontWeight.bold)), Gap(8),
                        _infoRow(Icons.calendar_today, "Created At", product.meta!.createdAt),
                        _infoRow(Icons.update, "Updated At", product.meta!.updatedAt),
                        _infoRow(Icons.qr_code, "Barcode", product.meta!.barcode),
                      ],
                    ),
                  ),
                ),
                const Gap(16),
              ],
            ),
          ),

          // Bottom Action Bar
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                   Get.toNamed(RouteHelpers.cartScreen,arguments: {'productCart':controller.product});
                    },
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    label: Text(
                      "ADD TO CART",
                      style: poppinsW600.copyWith(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                Gap(16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.flash_on, color: Colors.white),
                    label: Text(
                      "BUY NOW",
                      style: poppinsW600.copyWith(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoCard(IconData icon, String title, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 5),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.orange),
          const Gap(6),
          Text(
            title,
            style: poppinsW700.copyWith(fontSize: 12),
          ),
          const Gap(4),
          Text(
            value,
            style: poppinsW400.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
  Widget _infoRow(IconData icon, String label, String? value)
  { if (value == null || value.isEmpty) {
    return  SizedBox.shrink();
  }
    return Padding( padding:
    const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
              icon, size: 18,
              color: Colors.blueAccent
          ),
          Gap(8),
          Text("$label: ", style: poppinsW700.copyWith(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ), );
  }
}

