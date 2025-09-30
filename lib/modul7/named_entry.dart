import 'package:flutter/material.dart';
import 'home1.dart';
import 'tujuan1.dart';
import 'modul7.dart';

class Entry extends StatelessWidget {
  const Entry({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage1(),
        '/tujuan': (context) => const TujuanPage1(),
        '/modul7': (context) => const Modul7(),
      },
    );
  }
}
