
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/cart_model.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

class CartRepo{
  CartRepo(this._dioClient);

  final DioClient _dioClient;


  Future<List<Carts>> fetchCart() async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.cart,
      );

      if (response.statusCode == 200 && response.data != null) {
        final CartModel productModel = CartModel.fromJson(response.data);
        return productModel.carts ?? <Carts>[];
      } else {
        return <Carts>[];
      }
    } on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }

  Future<Carts> getCartsDetail(final int id) async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        '${Endpoints.cart}/$id',
      );
      return Carts.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.toString());
      rethrow;
    } catch (e) {
      debugPrint(e.toString());
      rethrow;
    }
  }

  Future<Carts> updateCartQuantity({
      required int cartId,
      required int productId,
      required int quantity,}) async {
    try {
      final Response response = await _dioClient.put(
        "${Endpoints.cart}/$cartId",
        data: {
          "merge": false,
          "products": [
            {
              "id": productId,
              "quantity": quantity,
            }
          ]
        },
      );
      return Carts.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> addCart(final Map<String,dynamic> params) async {
    try {
      final Response<dynamic> response = await _dioClient.post(
        Endpoints.cart, data: params,
      );
      return response.statusCode == 201 ? true : false;
    } on DioException catch (e) {
      debugPrint(e.toString());
      rethrow;
    } catch (e) {
      debugPrint(e.toString());
      rethrow;
    }
  }
}