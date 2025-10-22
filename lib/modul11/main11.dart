import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modul11/view/home.dart';

class Main11 extends StatelessWidget {
  const Main11({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tasbih Digital GetX',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: Home11(),
    );
  }
}
