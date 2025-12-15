import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/product_model.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/routes/route_helpers.dart';
import 'package:product_test_api/view/screens/products/product/controller/product_controller.dart';
import 'package:product_test_api/view/screens/products/product/widget/category_row_widget.dart';

import 'widget/product_row_widget.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductController>(
      init: ProductController(productRepo: Get.find()),
      builder: (ProductController controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.lightBlueAccent,
            title: Text(
              'Products',
              style: poppinsW700.copyWith(fontSize: 20),
            ),
            actions: [
              IconButton(onPressed: (){
               Get.toNamed(RouteHelpers.cartScreen);
              }, icon:Icon(Icons.shopping_cart)),
              IconButton(onPressed: (){
                Get.toNamed(RouteHelpers.quotesScreen);
              },
                  icon:Icon(Icons.edit))
            ],
            centerTitle: true,
          ),
          body: Column(
            children: [
              SizedBox(
                height: 50,
                child: CategoryRowWidget(
                      categories: controller.categories,
                      selectedCategory: controller.selectedCategory,
                      onTap: (category) {
                        controller.filterByCategory(category);
                      },
                )
              ),
              Expanded(
                child: controller.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : controller.filteredProducts.isEmpty
                    ? const Center(child: Text("No products found"))
                    : ProductGridWidget(
                  products: controller.filteredProducts,
                  onTap: (Products product) {
                  Get.toNamed(RouteHelpers.productDetailScreen,arguments: {'product':product});
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
