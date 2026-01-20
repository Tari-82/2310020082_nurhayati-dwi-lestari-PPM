import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/penjual_view.dart';
import 'views/paket_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Penjual',
      home: PaketView(),
    );
  }
}
