import 'package:flutter/material.dart';
import 'package:mobile_practicum/modul7/home.dart';
import 'package:mobile_practicum/modul7/home1.dart';
import 'package:mobile_practicum/modul7/named_entry.dart';


class Modul7 extends StatelessWidget {
  const Modul7({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Praktikum Mobile - Modul 7",
          style: TextStyle(color: Colors.black),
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
                  MaterialPageRoute(builder: (context) => const Home()),
                );
              },
              child: const Text('Navigasi MaterialPageRouter'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Entry()),
                );
              },
              child: const Text('Navigasi NamedRoute'),
            ),
          ],
        ),
      ),
    );
  }
}
