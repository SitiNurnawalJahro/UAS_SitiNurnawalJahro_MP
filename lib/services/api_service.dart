import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "http://192.168.1.10:3000/api";

  Future<List<dynamic>> getMenu() async {
    final res = await http.get(Uri.parse("$baseUrl/menu"));
    return json.decode(res.body);
  }

  Future<void> addMenu(String nama, int harga) async {
    await http.post(Uri.parse("$baseUrl/menu"),
        body: {"nama": nama, "harga": harga.toString()});
  }

  Future<void> deleteMenu(String id) async {
    await http.delete(Uri.parse("$baseUrl/menu/$id"));
  }
}