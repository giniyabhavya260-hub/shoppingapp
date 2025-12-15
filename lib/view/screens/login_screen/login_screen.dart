import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:product_test_api/common_widget/common_button_widget.dart';
import 'package:product_test_api/common_widget/common_text_widget.dart';
import 'package:product_test_api/gen/assets.gen.dart';
import 'package:product_test_api/helper/style.dart';
import 'package:product_test_api/view/screens/login_screen/controller/login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {


  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init:  LogInController(loginRepo: Get.find()),
        builder: (LogInController controller){return

      Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Gap(40),
              Center(
                child: Image.asset(
                  Assets.png.icFrd.path,
                  height: 150,
                  width: 150,
                ),
              ),
               Gap(40),

              Container(
                padding:  EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset:  Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                     Gap(20),

                    CommonTextWidget(
                      txtController: controller.txtUserName,
                      hintText: "User Name",
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: const Icon(Icons.email_outlined),
                      textInputAction: TextInputAction.next,
                    ),

                     Gap(15),

                    CommonTextWidget(
                      txtController: controller.txtPassword,
                      hintText: "Password",
                      isPasswordVisible: !isPasswordVisible,
                      prefixIcon: const Icon(Icons.lock_outline),
                      obscureText: true,
                      onSuffixIconTap: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),

                     Gap(10),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child:  Text(
                          "Forgot Password?",
                          style: poppinsW500.copyWith(
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                    ),

                     Gap(10),

                    CommonButton(
                      onPressed: () {
                        controller.checkValidationLogin(context);
                      },
                      btnText: "Log In",
                      backgroundColor: Colors.deepPurple,
                      radius: 12,
                      txtColor: Colors.white,
                      width: double.infinity,
                      fontSize: 16,
                    ),
                  ],
                ),
              ),
               Gap(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don’t have an account? "),
                  TextButton(
                    onPressed: () {},
                    child:  Text(
                      "Sign Up",
                      style:  poppinsW700.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
        }
        );
  }
}
