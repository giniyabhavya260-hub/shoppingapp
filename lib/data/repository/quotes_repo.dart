
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/quotes_model.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

class QuotesRepo {
  QuotesRepo(this._dioClient);

  DioClient _dioClient;


  Future<QuotesModel> fetchQuotes() async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.quotes,
      );

      return QuotesModel.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }
}