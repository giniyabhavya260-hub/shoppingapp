import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/todos_model.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

class TodosRepo {
  TodosRepo(this._dioClient);

  final DioClient _dioClient;


  Future<TodosModel> fetchTodos() async {
    try {
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.todos,
      );

      return TodosModel.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }

  Future<Todos> updateTodo(int id, bool completed) async {
    try {
      final response = await _dioClient.put(
        '${Endpoints.todos}/$id',
        data: {"completed": completed}
      );
      return Todos.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }


}