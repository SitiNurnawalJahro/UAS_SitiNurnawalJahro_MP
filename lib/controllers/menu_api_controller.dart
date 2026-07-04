import 'package:get/get.dart';

class MenuController extends GetxController {
  var menuList = <Map<String, dynamic>>[
    {
      "id": "1",
      "nama": "Pecel Komplit",
      "harga": 15000,
    },
    {
      "id": "2",
      "nama": "Pecel Ayam",
      "harga": 20000,
    },
    {
      "id": "3",
      "nama": "Pecel Lele",
      "harga": 18000,
    },
    {
      "id": "4",
      "nama": "Es Teh Manis",
      "harga": 5000,
    },
    {
      "id": "5",
      "nama": "Jeruk Hangat",
      "harga": 7000,
    },
  ].obs;

  void addMenu(String nama, int harga) {
    menuList.add({
      "id": DateTime.now().millisecondsSinceEpoch.toString(),
      "nama": nama,
      "harga": harga,
    });
  }

  void deleteMenu(String id) {
    menuList.removeWhere((e) => e["id"] == id);
  }
}
