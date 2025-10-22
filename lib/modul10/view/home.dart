import 'package:flutter/material.dart';
import 'package:mobile_practicum/modul10/modul10.dart';
import '../model/game.dart';
import '../viewmodel/fetchgame.dart';

class Home10 extends StatefulWidget {
  const Home10({super.key});

  @override
  Home10State createState() => Home10State();
}

class Home10State extends State<Home10> {
  late Future<List<Game>> gameList;

  @override
  void initState() {
    super.initState();
    loadGames();
  }

  Future<List<Game>> loadGames() async {
    gameList = fetchGames();
    return gameList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent.shade400,
      appBar: AppBar(
        backgroundColor: Colors.amberAccent.shade400,
        title: const Text(
          'Flutter Game',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Modul10()),
            );
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _searchBar(),
            const SizedBox(height: 10),
            FutureBuilder<List<Game>>(
              future: fetchGames(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text('Tidak ada data game. ');
                } else {
                  final games = snapshot.data!.take(25).toList();
                  return Expanded(
                    child: ListView.builder(
                      itemCount: games.length,
                      itemBuilder: (context, index) {
                        final game = games[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/detail',
                              arguments: game.id,
                            );
                          },
                          child: _listItem(
                            game.thumbnail,
                            game.title,
                            game.genre,
                          ),
                        );
                      },
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

TextField _searchBar() {
  return TextField(
    cursorColor: Colors.blue,
    decoration: InputDecoration(
      fillColor: Colors.blue.shade50,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(width: 0, style: BorderStyle.none),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
      prefixIcon: const Icon(
        Icons.search_outlined,
        color: Colors.blue,
        size: 30,
      ),
      hintText: 'Cari Game',
      hintStyle: TextStyle(fontSize: 14, color: Colors.grey.withOpacity(0.7)),
    ),
  );
}

Card _listItem(String urlCover, String judul, String genre) {
  return Card(
    clipBehavior: Clip.antiAlias,
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    child: ListTile(
      tileColor: Colors.blue.shade50,
      leading: SizedBox(
        width: 75,
        height: 75,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(urlCover, scale: 3, fit: BoxFit.cover),
        ),
      ),
      title: Text(judul),
      subtitle: Text(genre),
      trailing: const Icon(Icons.more_vert),
      isThreeLine: false,
      titleAlignment: ListTileTitleAlignment.center,
    ),
  );
}
