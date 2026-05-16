import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Baris dan Kolom")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [buildRow(1), buildRow(2), buildRow(3)],
        ),
      ),
    );
  }

  // Fungsi untuk membuat 1 baris
  Widget buildRow(int rowNumber) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text("Baris $rowNumber, Kolom 1"),
        Text("Baris $rowNumber, Kolom 2"),
        Text("Baris $rowNumber, Kolom 3"),
      ],
    );
  }
}
