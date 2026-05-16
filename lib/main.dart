// import 'package:flutter_application_1/contoh_stateless.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/homepage.dart';
import 'package:flutter_application_1/mahasiswa_form.dart';
import 'package:flutter_application_1/matakuliah_form.dart';
import 'package:flutter_application_1/parsing.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MatakuliahForm(),
    );
  }
}
