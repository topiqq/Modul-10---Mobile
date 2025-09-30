import 'package:flutter/material.dart';
import 'tugas/maintugas.dart';
import 'praktikum/mainmain.dart';
import '../main.dart';

class Modul8 extends StatelessWidget {
  const Modul8({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Praktikum Mobile - Modul 8",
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
                  MaterialPageRoute(builder: (context) => const Main8()),
                );
              },
              child: const Text('Praktikum'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Main8Tugas()),
                );
              },
              child: const Text('Tugas'),
            ),
          ],
        ),
      ),
    );
  }
}
