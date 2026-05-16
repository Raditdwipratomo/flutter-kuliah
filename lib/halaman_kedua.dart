import 'package:flutter/material.dart';

class HalamanKedua extends StatelessWidget {
  const HalamanKedua({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HalamanKedua")),
      body: Center(child: Text("Selamat Datang di Halaman Kedua")),
    );
  }
}
