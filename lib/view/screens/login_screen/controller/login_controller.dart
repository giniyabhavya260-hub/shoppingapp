import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/data/repository/login_repo.dart';
import 'package:product_test_api/routes/route_helpers.dart';

class LogInController extends GetxController {
  LogInController({required this.loginRepo});

  final LoginRepo loginRepo;
  final txtUserName = TextEditingController();
  final txtPassword = TextEditingController();



  bool isLoading = false;

  void setLoading(bool value) {
    isLoading = value;
    update();
  }

  void checkValidationLogin(BuildContext context) {
    final username = txtUserName.text.trim();
    final password = txtPassword.text.trim();

    if (username.isEmpty) {
      showSnackBar(context, 'place enter a UserName');
    } else if (password.isEmpty) {
      showSnackBar(context, 'place enter a PassWord');
    } else {
      final params = {
        "username": username,
        "password": password,
      };
      loginUser(params);
    }
  }

  Future<void> loginUser(Map<String, dynamic> params) async {
    try {
      setLoading(true);
      final token = await loginRepo.login(params);

      if (token != null) {
        Get.snackbar("Success", "Login Successful ");
        debugPrint("TOKEN: $token");
        Get.offAllNamed(RouteHelpers.commonNavi);
      } else {
        Get.snackbar("Error", "Invalid login credentials");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong, please try again.");
      debugPrint("Login Exception: $e");
    } finally {
      setLoading(false);
    }
  }

  @override
  void onClose() {
    txtUserName.dispose();
    txtPassword.dispose();
    super.onClose();
  }

}
void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: const Duration(milliseconds: 1000),
      backgroundColor: Colors.red,
      behavior: SnackBarBehavior.fixed,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Row(
        children: [
          const Icon(Icons.error, color: Colors.white),
          Gap(8),
          Expanded(
            child: Text(message, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    ),
  );
}

