import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg1_27/widgets/widget_button.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/controller/profile_controller.dart';


class ProfilePage extends StatelessWidget {
   ProfilePage({super.key});

   final ProfileController controller = Get.put(ProfileController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("asset/avatar.jpeg"),
            ),
            const SizedBox(height: 16),
            const Text(
              "Osmar",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Flutter Developer",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 40),
             CustomButton(
              text: "Log Out",
              textColor: Colors.red,
              onPressed: () {
                controller.logout();
              },
            ),
          ],
        ),
      ),
    );
  }
}