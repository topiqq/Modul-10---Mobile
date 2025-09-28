import 'package:flutter/material.dart';
import 'package:mobile_practicum/modul6/list.dart';
import 'package:mobile_practicum/modul6/grid.dart';
import 'package:mobile_practicum/modul6/gridview_builder.dart';
import 'package:mobile_practicum/modul6/listview_builder.dart';
import 'package:mobile_practicum/modul6/tugas.dart';

class Modul6 extends StatelessWidget {
  const Modul6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kumpulan Tugas Praktikum Mobile",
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
                  MaterialPageRoute(
                    builder: (context) => const PraktikumGrid(),
                  ),
                );
              },
              child: const Text('GridView'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PraktikumList(),
                  ),
                );
              },
              child: const Text('ListView'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const GridViewState(title: 'Demo GridView.builder')),
                );
              },
              child: const Text('GridView Builder'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context, MaterialPageRoute(builder: (context) => const GridViewPage(title: 'Demo ListView.builder')),
                );
              },
              child: const Text('ListView Builder'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context, MaterialPageRoute(builder: (context) => const DemoListViewBuilder()),
                );
              },
              child: const Text('Daftar Game (ListView Builder)'),
            ),
          ],
        ),
      ),
    );
  }
}
