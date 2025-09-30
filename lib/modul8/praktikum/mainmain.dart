import 'package:flutter/material.dart';
import 'home8.dart';
import 'tujuan8.dart';
import '../modul8.dart';

class Main8 extends StatelessWidget {
  const Main8({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Home8(),
        '/modul8': (context) => const Modul8(),
        Tujuan8.routeName: (context) => const Tujuan8(),
      },
    );
  }
}
