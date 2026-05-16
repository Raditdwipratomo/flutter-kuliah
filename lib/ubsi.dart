import 'package:flutter/material.dart';

class Ubsi extends StatelessWidget {
  const Ubsi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Halaman UBSI")),
      body: Center(
        child: Text(
          "Selamat Datang di Halaman Universitas Bina Sarana Informatika",
        ),
      ),
    );
  }
}
