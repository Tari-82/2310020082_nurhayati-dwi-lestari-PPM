import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/paket.dart';

class PaketController extends GetxController {
  var paketList = <Paket>[].obs;

  final String baseUrl = 'http://127.0.0.1:8000/api/paket';

  @override
  void onInit() {
    fetchPaket();
    super.onInit();
  }

  void fetchPaket() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      var data = json.decode(response.body) as List;
      paketList.value = data.map((e) => Paket.fromJson(e)).toList();
    }
  }

  void tambahPaket(Paket paket) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(paket.toJson()),
    );

    if (response.statusCode == 201) {
      fetchPaket();
      Get.back();
    }
  }

  // UPDATE
  void updatePaket(int id, String harga, String jenis) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'Harga': harga, 'jenis': jenis}),
    );

    if (response.statusCode == 200) {
      fetchPaket();
      Get.back();
    }
  }


void hapusPaket(int id) async {
  try {
    print("DELETE PAKET ID: $id");

    final response = await http.delete(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
    );

    print("DELETE STATUS: ${response.statusCode}");
    print("DELETE BODY: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 204) {
      paketList.removeWhere((item) => item.paketId == id);

      Get.snackbar(
        'Berhasil',
        'Data paket berhasil dihapus',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        'Gagal',
        'Gagal menghapus data paket',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  } catch (e) {
    print("DELETE ERROR: $e");
    Get.snackbar(
      'Error',
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}

}
