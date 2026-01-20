import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/penjual_controller.dart';
import 'tambah_penjual.dart';
import 'ubah_penjual.dart';

class PenjualView extends StatelessWidget {
  PenjualView({super.key});

  // ✅ controller DI-INISIALISASI SATU KALI
  final PenjualController controller = Get.put(PenjualController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Penjual"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Get.to(() => TambahPenjual());
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.penjualList.isEmpty) {
          return const Center(child: Text("Tidak ada data penjual"));
        }

        return ListView.builder(
          itemCount: controller.penjualList.length,
          itemBuilder: (context, index) {
            final penjual = controller.penjualList[index];

            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                title: Text(penjual.namaPenjual),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Username : ${penjual.username}"),
                    Text("Telepon  : ${penjual.telp}"),
                    Text("Alamat   : ${penjual.alamat}"),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () {
                        Get.to(() => UbahPenjual(penjual: penjual));
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        controller.hapusPenjual(penjual.id!);
                      },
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
