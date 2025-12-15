  import 'package:dio/dio.dart';
  import 'package:flutter/material.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

  class LoginRepo {
    LoginRepo(this._dioClient);

    final DioClient _dioClient;

    Future<String?> login(Map<String, dynamic> params) async {
      try {
        final Response response = await _dioClient.post(
          Endpoints.login,
          data: params,
        );
        debugPrint("LOGIN RESPONSE: ${response.data}");
        debugPrint("STATUS CODE: ${response.statusCode}");

        if (response.statusCode == 200 || response.statusCode == 201) {
          final data = response.data;
          return data['accessToken'];
        } else {
          return null;
        }
      } on DioException catch (e) {
        debugPrint("Login DioException: ${e.message}");
        rethrow;
      } catch (e) {
        debugPrint("Login Exception: $e");
        rethrow;
      }
    }
  }
