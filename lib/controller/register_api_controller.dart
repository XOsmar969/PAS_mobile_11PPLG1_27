import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg1_27/network/register_network.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pas_mobile_11pplg1_27/routes/routes.dart';


class RegisterApiController extends GetxController { 
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController fullnameController = TextEditingController();
  
  var isLoading = false.obs;
  

  void registerApi() async {
    isLoading.value = true;
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();
    String email = emailController.text.trim();
    String fullname = fullnameController.text.trim();
    
  
    if (username.isEmpty || password.isEmpty || email.isEmpty || fullname.isEmpty) {
      Get.snackbar("Error", "Username, password, email, dan fullname tidak boleh kosong");
      return; 
    }
    
    try {
      final response = await http.post(
        Uri.parse(RegisterNetwork.registerUrl),
        body: {"username": username, "password": password, "email": email, "fullname": fullname},
      );
      
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        
        if (data['status'] == true) {
        
          Get.snackbar("Sukses", data['message'] ?? "Pendaftaran berhasil. Silakan Login.");
          
      
          Get.offAllNamed(AppRoutes.loginapi); 
        } else {
        
          Get.snackbar("Gagal", data['message'] ?? "Register gagal, coba lagi.");
        }
      } else {
        Get.snackbar("Error", "Server error: ${response.statusCode}");
      }
    } catch (error) {
      Get.snackbar("Error", "Koneksi atau Kesalahan tak terduga: ${error.toString()}");
    } finally {

      isLoading.value = false; 
    }
  }
}