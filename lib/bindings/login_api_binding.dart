import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/controller/login_api_controller.dart';

class LoginApiBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(LoginApiController());
      
  }
}