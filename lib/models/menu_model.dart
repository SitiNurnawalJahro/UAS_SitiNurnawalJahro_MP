class MenuModel {
  String? id;
  String? nama;
  int? harga;

  MenuModel({this.id, this.nama, this.harga});

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['id'],
      nama: json['nama'],
      harga: json['harga'],
    );
  }
}