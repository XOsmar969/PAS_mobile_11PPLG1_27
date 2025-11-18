import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg1_27/page/home_page.dart';
import 'package:pas_mobile_11pplg1_27/page/login_api.dart';
import 'package:pas_mobile_11pplg1_27/page/produk_table.dart';
import 'package:pas_mobile_11pplg1_27/page/register_page.dart';
import 'package:pas_mobile_11pplg1_27/controller/home_controller.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/routes/routes.dart';
import 'package:pas_mobile_11pplg1_27/routes/pages.dart';


void main() {
  Get.put(HomeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
       initialRoute: AppRoutes.loginapi,
      getPages: AppPages.pages,
      home:  HomePage(),
    );
  }
}
