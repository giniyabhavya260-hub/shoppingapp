import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/recipes_model.dart';
import '../network/dio_client.dart';
import '../network/api_end_points.dart';

class RecipesRepo {
  final DioClient _dioClient;

  RecipesRepo(this._dioClient);


  Future<RecipeModel> fetchRecipes() async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.recipes,
      );


      return RecipeModel.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }
}
