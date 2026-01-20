import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/penjual_controller.dart';
import '../models/penjual.dart';

class UbahPenjual extends StatefulWidget {
  final Penjual penjual;

  const UbahPenjual({super.key, required this.penjual});

  @override
  State<UbahPenjual> createState() => _UbahPenjualState();
}

class _UbahPenjualState extends State<UbahPenjual> {
  final PenjualController controller = Get.find<PenjualController>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController telpController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();

  @override
  void initState() {
    super.initState();
    usernameController.text = widget.penjual.username;
    namaController.text = widget.penjual.namaPenjual;
    telpController.text = widget.penjual.telp;
    alamatController.text = widget.penjual.alamat;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Penjual")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: usernameController,
              readOnly: true,
              decoration: const InputDecoration(labelText: "Username"),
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
                await controller.updatePenjual(
                  widget.penjual.id!,
                  Penjual(
                    id: widget.penjual.id,
                    username: widget.penjual.username,
                    namaPenjual: namaController.text,
                    telp: telpController.text,
                    alamat: alamatController.text,
                  ),
                );
              },
              child: const Text("Simpan Perubahan"),
            ),
          ],
        ),
      ),
    );
  }
}
