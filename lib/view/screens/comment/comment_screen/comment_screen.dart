
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/comment/comment_screen/controller/comment_controller.dart';
import 'package:product_test_api/view/screens/comment/comment_screen/widget/comment_row_widget.dart';

class CommentScreen extends StatelessWidget {
  const CommentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommentController>(
      init:CommentController(commentRepo: Get.find()),
        builder: (CommentController controller){
        return Scaffold(
          appBar: AppBar(
          title: Text('Comment List',style: poppinsW700,),
            centerTitle: true,
          ),
          body: controller.isLoading
            ? Center(child: CircularProgressIndicator(),)
        : controller.comments!=null?CommentRowWidget(
              comments: controller.comments!):Container(),
        );
        });
  }
}
