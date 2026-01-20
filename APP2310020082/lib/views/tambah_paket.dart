import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/paket_controller.dart';
import '../models/paket.dart';

class TambahPaketView extends StatelessWidget {
  final PaketController controller = Get.find();

  final hargaController = TextEditingController();
  final idPenjualController = TextEditingController();
  final jenisController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Paket')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: hargaController,
              decoration: const InputDecoration(labelText: 'Harga'),
            ),
            TextField(
              controller: idPenjualController,
              decoration: const InputDecoration(labelText: 'ID Penjual'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: jenisController,
              decoration: const InputDecoration(labelText: 'Jenis'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {  
                controller.tambahPaket(
                  Paket(
                    harga: hargaController.text,
                    idPenjual: int.parse(idPenjualController.text),
                    jenis: jenisController.text,
                  ),
                );
              },
              child: const Text('Simpan'),
            )
          ],
        ),
      ),
    );
  }
}
