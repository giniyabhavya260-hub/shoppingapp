
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/post_model.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/post_screens/post_screen/controller/post_controller.dart';
import 'package:product_test_api/view/screens/post_screens/post_screen/widget/bottom_sheet_widget.dart';
import 'package:product_test_api/view/screens/post_screens/post_screen/widget/post_row_widget.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PostController>(
      init: PostController(postRepo: Get.find(),commentRepo: Get.find()),
        builder: (PostController controller) {
          return Scaffold(
            appBar:  AppBar(
              title: Text("Post", style: poppinsW700.copyWith(fontWeight: FontWeight.bold,fontSize:20),),
              centerTitle: true,
            ),
               body: controller.isLoading
              ? Center(child: CircularProgressIndicator(),)
              : ListView.builder(
                   itemCount: controller.postList.length,
                   itemBuilder:(context ,index){
                     return PostRowWidget(posts: controller.postList[index],
                         onPressed: (Posts post) {
                           if (post.comments != null) {
                             showModalBottomSheet(
                               context: context,
                               isScrollControlled: true,
                               shape: const RoundedRectangleBorder(
                                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                               ),
                               builder: (context) {
                                 return BottomSheetWidget(comments: post.comments!);
                               },
                             );
                           }
                         },
                         );
                   } ),
          );
        });

  }
}
