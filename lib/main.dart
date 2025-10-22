import 'package:flutter/material.dart';
import 'modul10/modul10.dart';
import 'modul9/modul9.dart';
import 'modul6/modul6.dart';
import 'modul7/modul7.dart';
import 'modul8/modul8.dart';
import 'modul11/modul11.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'indonesia', home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mobile Practicum'
        ),
        backgroundColor: Colors.greenAccent,
      ),
      backgroundColor: Colors.greenAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Modul6()),
                );
              },
              child: const Text('Modul 6 - Mobile Practicum'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Modul7()),
                );
              },
              child: const Text('Modul 7 - Mobile Practicum'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Modul8()),
                );
              },
              child: const Text('Modul 8 - Mobile Practicum'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Modul9()),
                );
              },
              child: const Text('Modul 9 - Mobile Practicum'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Modul10()),
                );
              },
              child: const Text('Modul 10 - Mobile Practicum'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Modul11()),
                );
              },
              child: const Text('Modul 11 - Mobile Practicum'),
            ),
          ],
        ),
      ),
    );
  }
}
