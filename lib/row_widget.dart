import 'package:flutter/material.dart';

void main() {
  runApp(RowWidget());
}

class RowWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Baris dan Kolom")),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [buildRow(1), buildRow(2), buildRow(3)],
          ),
        ),
      ),
    );
  }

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
