import 'package:flutter/material.dart';

class MenuCard extends StatelessWidget {
  final dynamic data;
  final VoidCallback onDelete;

  const MenuCard({super.key, this.data, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(data['nama']),
        subtitle: Text("Rp ${data['harga']}"),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(child: Text("Edit")),
            PopupMenuItem(child: Text("Delete"), onTap: onDelete),
          ],
        ),
      ),
    );
  }
}
