import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg1_27/page/produk_table.dart';
import 'package:pas_mobile_11pplg1_27/page/profile_page.dart';
import 'package:pas_mobile_11pplg1_27/page/favorite_page.dart';



class HomeController extends GetxController {
  var currentIndex = 0.obs;

  final List<Widget> pages = [
    ProdukTable(),
    ProfilePage(),
    FavoritePage(),
  ];

  final List<String> titles = [
    "Products Table",
    "Profile Page",
    "Favorite Page",
  ];

  void changePage(int index) {
    currentIndex.value = index;
  }
}
