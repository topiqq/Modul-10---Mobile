import 'package:flutter/material.dart';
import 'tujuan_tugas.dart';
import 'tugasroute.dart';
import 'modul7.dart';

class TugasEntry extends StatelessWidget {
  const TugasEntry({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const TugasRoute(),
        '/tujuanroute': (context) => TujuanTugas(),
        '/modul7': (context) => const Modul7(),
      }
    );
  }
}
