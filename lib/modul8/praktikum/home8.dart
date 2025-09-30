import 'package:flutter/material.dart';
import 'tujuan8.dart';
import 'screen_argument.dart';

class Home8 extends StatelessWidget {
  const Home8({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Home'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/modul8');
          },
        ),
      ),
      body: Center( 
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Ini halaman Home', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 15),
            OutlinedButton(
              onPressed: () {
                final args = ScreenArguments(
                  'Forza Horizon 6',
                  'Genre: Arcade - Open World',
                  'Forza Horizon 6 adalah game yang menawarkan pengalaman berkendara yang realistis.',
                );
                Navigator.pushNamed(
                  context,
                  Tujuan8.routeName,
                  arguments: args,
                );
              },
              child: const Text('Ke Halaman Tujuan'),
            ),
          ],
        ),
      ),
    );
  }
}

