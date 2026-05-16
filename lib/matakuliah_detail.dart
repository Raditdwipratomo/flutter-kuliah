import 'package:flutter/material.dart';

class MatakuliahDetail extends StatelessWidget {
  final String mataKuliah;
  final String sks;
  final String semester;

  const MatakuliahDetail({
    super.key,
    required this.mataKuliah,
    required this.sks,
    required this.semester,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Detail Mata Kuliah",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Mata Kuliah : $mataKuliah"),
            Text("Sks : $sks"),
            Text("Semester : $semester"),
          ],
        ),
      ),
    );
  }
}
