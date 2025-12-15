import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/comment_model.dart';
import 'package:product_test_api/data/repository/comment_repo.dart';

class CommentController extends GetxController {
  CommentController({required this.commentRepo});

  final CommentRepo commentRepo;

  bool isLoading = false;

  Comments? comments;
  int? postId;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      postId = Get.arguments['postId'];
    }
    getComments();
  }

  Future<void> getComments() async {
    if (postId == null) return;

    try {
      isLoading = true;
      update();

      final CommentModel commentModel = await commentRepo.fetchComments();


      if((commentModel.comments??[]).isNotEmpty){
        final List<Comments> commentList = commentModel.comments!;

        comments = commentList.firstWhereOrNull((element) => (element.id==postId),);
        update();
      }
    } catch (e) {
      debugPrint("Error fetching comments: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

}
