

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/recipes_model.dart';
import 'package:product_test_api/data/repository/recipes_repo.dart';

class RecipeController extends GetxController{
  RecipeController({required this.recipesRepo});

  final RecipesRepo recipesRepo;
  int? userId;
  Recipes? recipes;
  RecipeModel? recipeModel;
  List<Recipes> recipesList =[];
  bool isLoading = false;
  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null) {
      userId = Get.arguments['usersId'];
    }
    getRecipes();
  }


  Future<void> getRecipes ()async{

    try{
      isLoading = true;
      update();


      final RecipeModel recipeModel = await recipesRepo.fetchRecipes();

      debugPrint("API recipes count: ${recipeModel.recipes?.length}");
      debugPrint("Looking for id: $userId");

     if((recipeModel.recipes??[]).isNotEmpty){
       final List<Recipes> recipesList = recipeModel.recipes!;
       recipes = recipesList.firstWhereOrNull((e) => (e.id==userId ));
     }
    }catch(e){
      debugPrint("Error fetching products: $e");
    } finally {
      isLoading = false;
      update();
    }
  }
}