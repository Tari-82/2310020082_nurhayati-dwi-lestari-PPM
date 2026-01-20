import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/penjual_controller.dart';
import '../models/penjual.dart';

class TambahPenjual extends StatelessWidget {
  TambahPenjual({super.key});

  // ✅ AMBIL controller yang SUDAH ADA
  final PenjualController controller = Get.find<PenjualController>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController telpController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Penjual")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama Penjual"),
            ),
            TextField(
              controller: telpController,
              decoration: const InputDecoration(labelText: "Telepon"),
            ),
            TextField(
              controller: alamatController,
              decoration: const InputDecoration(labelText: "Alamat"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (usernameController.text.isEmpty ||
                    passwordController.text.isEmpty ||
                    namaController.text.isEmpty) {
                  Get.snackbar(
                    'Error',
                    'Semua field wajib diisi',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                  return;
                }

                final penjual = Penjual(
                  username: usernameController.text,
                  password: passwordController.text,
                  namaPenjual: namaController.text,
                  telp: telpController.text,
                  alamat: alamatController.text,
                );

                await controller.addPenjual(penjual);
                Get.back();
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
