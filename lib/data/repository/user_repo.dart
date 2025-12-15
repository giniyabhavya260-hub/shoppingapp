
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/user_model.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

class UserRepo {

  UserRepo(this._dioClient);

  final DioClient _dioClient;


  Future<List<Users>> fetchUser() async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.users,
      );
      debugPrint("API Response: ${response.data}");
      if (response.statusCode == 200 && response.data != null) {
        final UserModel userModel = UserModel.fromJson(response.data);
        debugPrint("Parsed user count: ${userModel.users?.length}");
        return userModel.users ?? <Users>[];
      } else {
        return <Users>[];
      }
    } on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }

  Future<Users> fetchUserDetail(final int id) async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        '${Endpoints.users}/$id',
      );
      return Users.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }
}