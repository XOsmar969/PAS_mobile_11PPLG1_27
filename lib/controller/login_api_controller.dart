import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/widgets.dart';
import 'package:pas_mobile_11pplg1_27/controller/home_controller.dart';
import 'package:pas_mobile_11pplg1_27/network/client_network.dart';
import 'package:pas_mobile_11pplg1_27/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginApiController extends GetxController {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final HomeController homeController = Get.put(HomeController());
  var isLoading = false.obs;

  void loginApi() async {

    isLoading.value = true;
    
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();
    
  
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Username dan password tidak boleh kosong");
     isLoading.value = false;
      return; 
    }

    try {

      final response = await http.post(
        
        Uri.parse(ClientNetwork.loginUrl),
        body: {"username": username, "password": password},
      );

    
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        
        if (data['status'] == true) {
          String? token = data['token'];
          
          if (token != null && token.isNotEmpty) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('token', token);
            Get.snackbar("Sukses", "Login berhasil ✅");
           
            Get.offAllNamed(AppRoutes.home);
           
          } else {
            Get.snackbar("Gagal", "Token tidak ditemukan dalam response");
         
          }
        } else {
          Get.snackbar("Gagal", data['message'] ?? "Login gagal");
        
        }
      } else {
        Get.snackbar("Error", "Server error: ${response.statusCode}");

      }
    } catch (error) {

      Get.snackbar("Error", "Koneksi atau Error Lain: ${error.toString()}");
    } finally {

      isLoading.value = false;
    }
  }
}