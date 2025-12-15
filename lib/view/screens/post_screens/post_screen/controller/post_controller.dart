import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/comment_model.dart';
import 'package:product_test_api/data/models/post_model.dart';
import 'package:product_test_api/data/repository/comment_repo.dart';
import 'package:product_test_api/data/repository/post_repo.dart';

class PostController extends GetxController {
  PostController({required this.postRepo, required this.commentRepo});

  final PostRepo postRepo;
  final CommentRepo commentRepo;

  List<Posts> postList = [];
  Comments? comments;
  bool isLoading = false;
  @override
  void onInit() {
    super.onInit();
    getPost();
  }

  Future<void> getPost() async {
    try {
      isLoading = true;
      final List<Posts> posts = await postRepo.fetchPost();

      getComments(posts);
    } catch (e) {
      debugPrint("Error fetching products: $e");
    } finally {
      update();
    }
  }

  Future<void> getComments(final List<Posts> posts) async {
    try {
      final CommentModel commentModel = await commentRepo.fetchComments();

      if ((commentModel.comments ?? []).isNotEmpty) {
        final List<Comments> commentList = commentModel.comments!;
        managePostData(posts, commentList);
      }
    } catch (e) {
      debugPrint("Error fetching comments: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

  void managePostData(
    final List<Posts> posts,
    final List<Comments> commentList,
  ) {
    if (postList.isNotEmpty && commentList.isEmpty) {
      postList = posts;

    } else if (posts.isNotEmpty && commentList.isNotEmpty) {
      postList = posts;
      for(int i=0;i<posts.length;i++){
        final Posts post = posts[i];
        postList[i].comments = commentList.firstWhereOrNull((element) => (element.id==post.id),);
      }
    }

    update();
  }
}
