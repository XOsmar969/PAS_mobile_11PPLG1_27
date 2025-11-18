import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/bindings/home_binding.dart';
import 'package:pas_mobile_11pplg1_27/page/favorite_page.dart';
import 'package:pas_mobile_11pplg1_27/page/home_page.dart';
import 'package:pas_mobile_11pplg1_27/page/profile_page.dart';
import 'package:pas_mobile_11pplg1_27/routes/routes.dart';
import 'package:pas_mobile_11pplg1_27/page/login_api.dart';
import 'package:pas_mobile_11pplg1_27/page/register_page.dart';
import 'package:pas_mobile_11pplg1_27/page/produk_table.dart';
import 'package:pas_mobile_11pplg1_27/bindings/login_api_binding.dart';
import 'package:pas_mobile_11pplg1_27/bindings/register_api_binding.dart';
import 'package:pas_mobile_11pplg1_27/bindings/produk_table_binding.dart';


class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.loginapi, page: () => LoginApiPage(), binding: LoginApiBinding()),
    GetPage(name: AppRoutes.register, page: () => RegisterPage(), binding: RegisterApiBinding()),
    GetPage(name: AppRoutes.produktable, page: () => ProdukTable(), binding: ProdukTableBinding()),
    GetPage(name: AppRoutes.home, page: () => HomePage(), binding: HomeBinding()),
    GetPage(name: AppRoutes.profile, page: () => ProfilePage()),
    GetPage(name: AppRoutes.favorite, page: () => FavoritePage()),
  ];
}
