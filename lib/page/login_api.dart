import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/controller/login_api_controller.dart';
import 'package:pas_mobile_11pplg1_27/widgets/widget_textfield.dart';
import 'package:pas_mobile_11pplg1_27/widgets/widget_button.dart';
import 'package:pas_mobile_11pplg1_27/routes/routes.dart';

class LoginApiPage extends StatelessWidget {
  LoginApiPage({super.key});

  final loginController = Get.put(LoginApiController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyTextField(
              textEditingController: loginController.usernameController,
              labelText: "Username",
            ),
            const SizedBox(height: 12),
            MyTextField(
              textEditingController: loginController.passwordController,
              labelText: "Password",
            ),
            const SizedBox(height: 20),

            Obx(() {
              return CustomButton(
                text: "Login",
                textColor: Colors.black,
                isLoading: loginController.isLoading.value,
                onPressed: loginController.isLoading.value
                    ? null
                    : loginController.loginApi,
              );
            }),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Belum pernah login?",
                  style: TextStyle(fontSize: 14),
                ),
                TextButton(
                  onPressed: () {
                    Get.toNamed(AppRoutes.register);
                  },
                  child: const Text(
                    "Register sekarang",
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
