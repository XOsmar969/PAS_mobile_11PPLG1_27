import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_27/helper/db_helper.dart';
import 'package:pas_mobile_11pplg1_27/models/table_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProdukController extends GetxController {
  var isLoading = false.obs;
  var standings = <TableModel>[].obs;
  final DBHelper dbHelper = DBHelper();

  @override
  void onInit() {
    super.onInit();
    fetchProdukTable();
  }

  fetchProdukTable() async {
    const url = "https://fakestoreapi.com/products";
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(url));
      print("status code: ${response.statusCode}");
      print("json result: ${response.body}");

      if (response.statusCode == 200) {
        final List standingData = jsonDecode(response.body);

        standings.assignAll(
          standingData.map((e) => TableModel.fromJson(e)).toList(),
        );
      } else {
        Get.snackbar("Error", "Failed to load data");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    isLoading.value = false;
  }

  void toggleBookmark(TableModel produk) async {
    final idx = standings.indexWhere((p) => p.id == produk.id);
    if (idx != -1) {
      standings[idx].isBookmarked = !standings[idx].isBookmarked;
      standings.refresh();
      {
        if (standings[idx].isBookmarked) {
          await dbHelper.insertFavorite(standings[idx]);
        } else {
          await dbHelper.deleteFavoriteById(standings[idx].id);
        }
      }
    }
  }
}
