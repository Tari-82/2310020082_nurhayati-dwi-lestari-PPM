import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/paket_controller.dart';
import '../models/paket.dart';

class UbahPaket extends StatefulWidget {
  final Paket paket;

  const UbahPaket({super.key, required this.paket});

  @override
  State<UbahPaket> createState() => _UbahPaketState();
}

class _UbahPaketState extends State<UbahPaket> {
  final PaketController controller = Get.find<PaketController>();

  late TextEditingController jenisController;
  late TextEditingController hargaController;

  @override
  void initState() {
    super.initState();

    // isi field dengan data lama
    jenisController = TextEditingController(text: widget.paket.jenis);
    hargaController = TextEditingController(text: widget.paket.harga);
  }

  @override
  void dispose() {
    jenisController.dispose();
    hargaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ubah Paket')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // INPUT JENIS
            TextField(
              controller: jenisController,
              decoration: const InputDecoration(
                labelText: 'Jenis Paket',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // INPUT HARGA
            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Harga',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),

            // TOMBOL SIMPAN
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (jenisController.text.isEmpty ||
                      hargaController.text.isEmpty) {
                    Get.snackbar(
                      'Error',
                      'Semua field wajib diisi',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                    return;
                  }

                  controller.updatePaket(
                    widget.paket.paketId!,
                    hargaController.text,
                    jenisController.text,
                  );
                },
                child: const Text('Simpan Perubahan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
