
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/comment_model.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

class CommentRepo {
  CommentRepo(this._dioClient);

  final DioClient  _dioClient;

  Future<CommentModel> fetchComments() async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.comments,
      );
        return CommentModel.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint('Dio Error (Comments): $e');
      rethrow;
    } catch (e) {
      debugPrint('Error (Comments): $e');
      rethrow;
    }
  }
}