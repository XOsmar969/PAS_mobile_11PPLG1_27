import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg1_27/controller/produk_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/widgets.dart';
import 'package:pas_mobile_11pplg1_27/widgets/widget_bookmark.dart';

class ProdukTable extends StatelessWidget {
  ProdukTable({super.key});
  final produkController = Get.put(ProdukController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Obx(() {
          if (produkController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            onRefresh: () {
              return produkController.fetchProdukTable();
            },
            child: ListView.builder(
              itemCount: produkController.standings.length,
              itemBuilder: (context, index) {
                final produk = produkController.standings[index];
                return Card(
                  child: ListTile(
                    trailing: WidgetBookmark(
                      initialValue: produk.isBookmarked,
                      onChanged: (isBookmarked) {
                        produkController.toggleBookmark(produk);
                      },
                    ),
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(produk.image),
                    ),
                    subtitle: Text(
                      "Produk " +
                          produk.id.toString() +
                          "  Deskripsi " +
                          produk.description +
                          "  Category " +
                          produk.category.name 
                    ),
                    title: Text(produk.title),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}