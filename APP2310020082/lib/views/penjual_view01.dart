import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service2310020082/views/tambah_penjual.dart';
import '../controllers/penjual_controller.dart';

class PenjualView01 extends StatelessWidget {
  PenjualView01({super.key});

  final PenjualController controller = Get.put(PenjualController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Penjual"),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.penjualList.isEmpty) {
                return const Center(
                  child: Text("Tidak ada data penjual"),
                );
              }

              return ListView.builder(
                itemCount: controller.penjualList.length,
                itemBuilder: (context, index) {
                  final penjual = controller.penjualList[index];

                  return Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(
                              penjual.photo ??
                                  'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  penjual.namaPenjual,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                Text("Username: ${penjual.username}"),
                                Text("Telepon: ${penjual.telp}"),
                              ],
                            ),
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
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => TambahPenjual());
                },
                child: const Text("Tambah Penjual"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
