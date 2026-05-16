import 'package:flutter/material.dart';
import 'package:flutter_application_1/mahasiswa_detail.dart';
import 'package:flutter_application_1/matakuliah_detail.dart';

class MatakuliahForm extends StatefulWidget {
  const MatakuliahForm({super.key});

  @override
  State<MatakuliahForm> createState() => _MatakuliahFormState();
}

class _MatakuliahFormState extends State<MatakuliahForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _matakuliahCtrl = TextEditingController();
  final TextEditingController _sksCtrl = TextEditingController();
  final TextEditingController _semesterCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tambah Matakuliah Form",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            matakuliahField(),
            SizedBox(height: 10),
            sksField(),
            SizedBox(height: 10),
            semesterField(),
            SizedBox(height: 10),
            tombolSimpan(context),
          ],
        ),
      ),
    );
  }

  Widget matakuliahField() {
    return TextField(
      decoration: InputDecoration(labelText: "Mata Kuliah"),
      controller: _matakuliahCtrl,
    );
  }

  Widget sksField() {
    return TextField(
      decoration: InputDecoration(labelText: "SKS"),
      controller: _sksCtrl,
      keyboardType: TextInputType.number,
    );
  }

  Widget semesterField() {
    return TextField(
      decoration: InputDecoration(labelText: "Semester"),
      controller: _semesterCtrl,
    );
  }

  Widget tombolSimpan(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MatakuliahDetail(
              mataKuliah: _matakuliahCtrl.text,
              sks: _sksCtrl.text,
              semester: _semesterCtrl.text,
            ),
          ),
        );
      },
      child: Text("Simpan"),
    );
  }
}
