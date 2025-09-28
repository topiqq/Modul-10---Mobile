import 'package:flutter/material.dart';

class PraktikumGrid extends StatelessWidget {
  const PraktikumGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo GridView',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Demo GridView'),
          backgroundColor: Colors.amber,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back),
          ),
        ),
        body: GridView(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          scrollDirection: Axis.vertical,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            tile(
              Colors.blueAccent.shade400,
              'assets/icon/graduated.png',
              'Kehadiran',
            ),
            tile(
              Colors.greenAccent.shade400,
              'assets/icon/schedule.png',
              'Jadwal Kuliah',
            ),
            tile(
              Colors.yellowAccent.shade400,
              'assets/icon/homeschooling.png',
              'Tugas',
            ),
            tile(
              Colors.redAccent.shade400,
              'assets/icon/timetable.png',
              'Pengumuman',
            ),
            tile(
              Colors.purpleAccent.shade400,
              'assets/icon/grades.png',
              'Nilai',
            ),
            tile(
              Colors.tealAccent.shade400,
              'assets/icon/pencil.png',
              'Catatan',
            ),
          ],
        ),
      ),
    );
  }
}

ClipRRect tile(Color warnaKotak, String gambar, String judul) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Container(
      color: warnaKotak,
      child: GridTile(
        footer: SizedBox(
          height: 45,
          child: GridTileBar(
            backgroundColor: Colors.black38,
            title: Text(
              judul,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        child: Image.asset(gambar, scale: 4),
      ),
    ),
  );
}
