import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/paket_controller.dart';
import 'ubah_paket.dart';
import 'tambah_paket.dart';

class PaketView extends StatelessWidget {
  PaketView({super.key});

  final PaketController controller = Get.put(PaketController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Paket'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Get.to(() => TambahPaketView());
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.paketList.isEmpty) {
          return const Center(child: Text('Data kosong'));
        }

        return ListView.builder(
          itemCount: controller.paketList.length,
          itemBuilder: (context, index) {
            final paket = controller.paketList[index];

            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                title: Text(paket.jenis),
                subtitle: Text('Harga : ${paket.harga}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ✏️ EDIT
                    InkWell(
                      onTap: () {
                        Get.to(() => UbahPaket(paket: paket));
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(Icons.edit, color: Colors.orange),
                      ),
                    ),

                    // 🗑️ DELETE
                    InkWell(
                      onTap: () {
                        controller.hapusPaket(paket.paketId!);
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(Icons.delete, color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
