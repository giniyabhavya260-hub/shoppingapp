
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/models/user_model.dart';
import 'package:product_test_api/data/repository/user_repo.dart';

class UserDetailController extends GetxController{
 final UserRepo userRepo;
  UserDetailController({required this.userRepo});

  Users? users;
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();

    if(Get.arguments != null){
     users = Get.arguments['user'];
     getUserDetail(users?.id ?? 0);
    }

  }

 Future<void> getUserDetail(int id) async {
   try {
     isLoading = true;
     update();

     users = await userRepo.fetchUserDetail(id);

     debugPrint("Fetched User Name: ${users?.firstName}");
   } catch (e) {
     debugPrint("Error fetching User detail: $e");
   } finally {
     isLoading = false;
     update();
   }
 }


}