import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../modul8.dart';
import 'home8tugas.dart';
import 'tujuan8tugas.dart';

class Main8Tugas extends StatelessWidget {
  const Main8Tugas({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0081c9),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/', // rute awal aplikasi
      routes: {
        Tujuan8Tugas.routeName: (context) => const Tujuan8Tugas(),
        '/': (context) => const Home8Tugas(),
        '/modul8': (context) => const Modul8(),
      },
    );
  }
}
