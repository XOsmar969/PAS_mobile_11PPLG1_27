import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/controller/produk_controller.dart';

class ProdukTableBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(ProdukController());
      
  }
}