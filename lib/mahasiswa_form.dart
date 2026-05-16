import 'package:flutter/material.dart';
import 'package:flutter_application_1/mahasiswa_detail.dart';

class MahasiswaForm extends StatefulWidget {
  const MahasiswaForm({super.key});

  @override
  State<MahasiswaForm> createState() => _MahasiswaFormState();
}

class _MahasiswaFormState extends State<MahasiswaForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nimCtrl = TextEditingController();
  final TextEditingController _namaCtrl = TextEditingController();
  final TextEditingController _alamatCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tambah Mahasiswa", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            nimField(),
            SizedBox(height: 10),
            namaField(),
            SizedBox(height: 10),
            alamatField(),
            SizedBox(height: 10),
            tombolSimpan(context),
          ],
        ),
      ),
    );
  }

  Widget nimField() {
    return TextField(
      decoration: InputDecoration(labelText: "NIM"),
      controller: _nimCtrl,
    );
  }

  Widget namaField() {
    return TextField(
      decoration: InputDecoration(labelText: "Nama"),
      controller: _namaCtrl,
    );
  }

  Widget alamatField() {
    return TextField(
      decoration: InputDecoration(labelText: "Alamat"),
      controller: _alamatCtrl,
    );
  }

  Widget tombolSimpan(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MahasiswaDetail(
              nim: _nimCtrl.text,
              nama: _namaCtrl.text,
              alamat: _alamatCtrl.text,
            ),
          ),
        );
      },
      child: Text("Simpan"),
    );
  }
}
