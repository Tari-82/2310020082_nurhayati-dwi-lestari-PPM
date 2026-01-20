import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/penjual.dart';

class PenjualController extends GetxController {
  var penjualList = <Penjual>[].obs;

  // Flutter Web
  final String apiUrl = 'http://127.0.0.1:8000/api/penjual';

  @override
  void onInit() {
    super.onInit();
    tangkapDataPenjual();
  }

  // ================= GET =================
  Future<void> tangkapDataPenjual() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        penjualList.assignAll(data.map((e) => Penjual.fromJson(e)).toList());
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // ================= POST (TAMBAH) =================
  Future<void> addPenjual(Penjual penjual) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(penjual.toJsonCreate()), // ✅ FIX
      );

      if (response.statusCode == 201) {
        await tangkapDataPenjual();
        Get.back();
        Get.snackbar(
          'Berhasil',
          'Data penjual berhasil ditambahkan',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'Gagal',
          response.body,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // ================= UPDATE =================
  Future<void> updatePenjual(int id, Penjual penjual) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(penjual.toJsonUpdate()), // ✅ FIX
      );

      if (response.statusCode == 200) {
        await tangkapDataPenjual();
        Get.back();
        Get.snackbar(
          'Berhasil',
          'Data penjual berhasil diubah',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'Gagal',
          response.body,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // ================= DELETE =================
  Future<void> hapusPenjual(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));

      if (response.statusCode == 200) {
        await tangkapDataPenjual();
        Get.snackbar(
          'Berhasil',
          'Data penjual berhasil dihapus',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'Gagal',
          response.body,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
