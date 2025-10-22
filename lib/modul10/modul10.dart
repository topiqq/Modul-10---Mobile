import 'package:flutter/material.dart';
import '../modul10/main10.dart';
import '../main.dart';

class Modul10 extends StatelessWidget {
  const Modul10({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Praktikum Mobile - Modul 10",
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
                  MaterialPageRoute(builder: (context) => const Main10()),
                );
              },
              child: const Text('Praktikum'),
            ),
            
          ],
        ),
      ),
    );
  }
}
