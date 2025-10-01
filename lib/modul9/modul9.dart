import 'package:flutter/material.dart';
import 'package:mobile_practicum/modul9/tugas/tasbihDigital.dart';
import 'praktikum2/main9_2.dart';
import 'praktikum1/main9_1.dart';
import '../main.dart';

class Modul9 extends StatelessWidget {
  const Modul9({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Praktikum Mobile - Modul 9",
          style: TextStyle(color: Colors.black),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MyApp()),
            );
          },
          icon: const Icon(Icons.arrow_back),
        ),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Main9_1()),
                );
              },
              child: const Text('Praktikum 1'),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Main9_2()),
                );
              },
              child: const Text('Praktikum 2'),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TasbihApp()),
                );
              },
              child: const Text('Tasbih Digital'),
            ),
          ],
        ),
      ),
    );
  }
}
