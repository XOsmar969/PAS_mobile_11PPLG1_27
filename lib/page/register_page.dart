import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg1_27/widgets/widget_textfield.dart';
import 'package:pas_mobile_11pplg1_27/controller/register_api_controller.dart';
import 'package:pas_mobile_11pplg1_27/widgets/widget_button.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/routes/routes.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

 
  final RegisterApiController registerApiController = Get.find<RegisterApiController>(); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register "),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            
      
            MyTextField(
              textEditingController: registerApiController.fullnameController,
              labelText: "Nama Lengkap",
            ),
            const SizedBox(height: 12),

           
            MyTextField(
              textEditingController: registerApiController.emailController,
              labelText: "Email",
            ),
            const SizedBox(height: 12),
            
           
            MyTextField(
              textEditingController: registerApiController.usernameController,
              labelText: "Username",
            ),
            const SizedBox(height: 12),
            
          
            MyTextField(
              textEditingController: registerApiController.passwordController,
              labelText: "Password",
              isObscure: true,
            ),
            const SizedBox(height: 30),

          
            Obx(() {
              return CustomButton(
                text: "Daftar Akun",
                textColor: Colors.white,
                isLoading: registerApiController.isLoading.value,
                onPressed: registerApiController.isLoading.value
                    ? null
                
                    : registerApiController.registerApi, 
              );
            }),

            const SizedBox(height: 20),

          
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Sudah punya akun?",
                  style: TextStyle(fontSize: 14),
                ),
                TextButton(
                  onPressed: () {
                    Get.back(); 
                  },
                  child: const Text(
                    "Login di sini",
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