
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/user_model.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/routes/route_helpers.dart';
import 'package:product_test_api/view/screens/users/user_screen/controller/user_controller.dart';
import 'package:product_test_api/view/screens/users/user_screen/widget/user_row%20_screen.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(
      init: UserController(userRepo: Get.find()),
        builder: (UserController controller){

        return Scaffold(
          appBar: AppBar(
            title: Text('User List',style: poppinsW700.copyWith(fontSize: 20),),
            centerTitle: true,
          ),
        body: controller.isLoading
            ? const Center(child: CircularProgressIndicator())
            : controller.errorMessage.isNotEmpty
            ? Center(child: Text(controller.errorMessage))
            : controller.userList.isEmpty
            ? const Center(child: Text("No users found"))
            : ListView.builder(
          itemCount: controller.userList.length,
          itemBuilder: (context, index) {
            return  UserRowWidget(users: controller.userList[index],
              onTap: (Users user) {
                  Get.toNamed(RouteHelpers.userDetailScreen,arguments: {'user': user});
              }, onPressed: (Users  users) {
              Get.toNamed(RouteHelpers.recipesScreen,arguments: {'usersId': users.id});
              },);
          },
        ),
        );
        }
        );
  }
}