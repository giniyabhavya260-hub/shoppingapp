import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/recipes/recipes_screen/controller/recipes_controller.dart';
import 'package:product_test_api/view/screens/recipes/recipes_screen/widget/recipes_row_widget.dart';

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RecipeController>(
        init: RecipeController(recipesRepo: Get.find()),
        builder: (RecipeController controller){
          return Scaffold(
            appBar: AppBar(
              title: Text('Recipes',style:poppinsW500.copyWith(fontSize: 20),),
            ),
            body: controller.isLoading
                ? Center(child: CircularProgressIndicator())
                : controller.recipes != null
                ? SingleChildScrollView(child: RecipesRowWidget(recipes: controller.recipes!))
                : Center(child: Text("Recipe not found")),
          );
        }
    );
  }
}
