import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/menu_api_controller.dart';

class MenuPage extends StatelessWidget {
  MenuPage({super.key});

  final MenuController c = Get.put(MenuController());

  final TextEditingController namaC = TextEditingController();
  final TextEditingController hargaC = TextEditingController();

  void tambahMenu(BuildContext context) {
    namaC.clear();
    hargaC.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Tambah Menu"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namaC,
              decoration: const InputDecoration(
                labelText: "Nama Menu",
              ),
            ),
            TextField(
              controller: hargaC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Harga",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              c.addMenu(
                namaC.text,
                int.tryParse(hargaC.text) ?? 0,
              );

              Get.back();
            },
            child: const Text("Simpan"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Menu Pecel Gen Z"),
        backgroundColor: Colors.green,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () => tambahMenu(context),
        child: const Icon(Icons.add),
      ),
      body: Obx(
        () => ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: c.menuList.length,
          itemBuilder: (context, index) {
            final item = c.menuList[index];

            return Card(
              elevation: 5,
              margin: const EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green.shade100,
                  child: const Icon(
                    Icons.restaurant_menu,
                    color: Colors.green,
                  ),
                ),
                title: Text(
                  item["nama"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "Rp ${item["harga"]}",
                ),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    c.deleteMenu(item["id"]);
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
