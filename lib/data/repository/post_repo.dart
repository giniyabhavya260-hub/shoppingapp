
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:product_test_api/data/models/post_model.dart';
import 'package:product_test_api/data/network/api_end_points.dart';
import 'package:product_test_api/data/network/dio_client.dart';

class PostRepo{
  PostRepo(this._dioClient);
 final  DioClient _dioClient;


  Future<List<Posts>> fetchPost ()async{
    
    try{
      final Response<dynamic> response = await _dioClient.get(
        Endpoints.post,
      );
      
      if(response.statusCode == 200 && response.data != null ){
        final PostModel postModel = PostModel.fromJson(response.data);
        return postModel.posts ?? <Posts>[];
      }else {
        return <Posts>[];
      }
    }on DioException catch (e) {
      debugPrint('Dio Error: $e');
      rethrow;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }


  // Future<List<Comments>> fetchComments(int postId) async {
  //   try {
  //     final Response<dynamic> response = await _dioClient.get(
  //       "${Endpoints.post}/$postId/comments",
  //     );
  //
  //     if (response.statusCode == 200 && response.data != null) {
  //       final List<dynamic> commentsJson = response.data['comments'];
  //       return commentsJson.map((e) => Comments.fromJson(e)).toList();
  //     } else {
  //       return <Comments>[];
  //     }
  //   } on DioException catch (e) {
  //     debugPrint('Dio Error (Comments): $e');
  //     rethrow;
  //   } catch (e) {
  //     debugPrint('Error (Comments): $e');
  //     rethrow;
  //   }
  // }
}