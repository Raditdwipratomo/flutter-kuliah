import 'package:flutter/material.dart';
import 'package:flutter_application_1/halaman_kedua.dart';
import 'package:flutter_application_1/ubsi.dart';
import 'package:flutter_application_1/widget/card_widget.dart';

class Parsing extends StatelessWidget {
  const Parsing({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Parsing Data", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          GestureDetector(
            child: CardWidget(
              judul: "Universitas Bina Sarana Informatika",
              icon: Icons.account_balance,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Ubsi()),
              );
            },
          ),
          GestureDetector(
            child: CardWidget(
              judul: "Pengenalan Flutter",
              icon: Icons.add_home_work,
            ),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HalamanKedua()),
              );
            },
          ),
          GestureDetector(
            child: CardWidget(judul: "Parsing Data", icon: Icons.add_location),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HalamanKedua()),
              );
            },
          ),
          GestureDetector(
            child: CardWidget(judul: "Mobile Programming", icon: Icons.android),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HalamanKedua()),
              );
            },
          ),
        ],
      ),
    );
  }
}
