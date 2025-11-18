import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/controller/home_controller.dart';

class HomePage extends StatelessWidget {
   HomePage({super.key});

 final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
   


    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(homeController.titles[homeController.currentIndex.value]),
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const UserAccountsDrawerHeader(
                accountName: Text("Someone"),
                accountEmail: Text("someone@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage("asset/avatar.jpeg"),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.table_chart),
                title: const Text("Products Table"),
                onTap: () {
                  homeController.changePage(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Profile"),
                onTap: () {
                  homeController.changePage(1);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.favorite),
                title: const Text("Favorite"),
                onTap: () {
                  homeController.changePage(2);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: IndexedStack(
                index: homeController.currentIndex.value,
                children: homeController.pages,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
