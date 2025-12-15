import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/product_model.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

class ProductRepo{
  ProductRepo(this._dioClient);

  final DioClient _dioClient;


  Future<List<Products>> fetchProducts() async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.products,
      );

      if (response.statusCode == 200 && response.data != null) {
        final ProductModel productModel = ProductModel.fromJson(response.data);
        return productModel.products ?? <Products>[];
      } else {
        return <Products>[];
      }
    } on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }
  Future<Products> getProductDetail(final int id) async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        '${Endpoints.products}/$id',
      );
      return Products.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.toString());
      rethrow;
    } catch (e) {
      debugPrint(e.toString());
      rethrow;
    }
  }

}