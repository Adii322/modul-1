import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class PemutarMusik extends StatefulWidget {
  const PemutarMusik({super.key});

  @override
  State<PemutarMusik> createState() => _PemutarMusikState();
}

class _PemutarMusikState extends State<PemutarMusik> {
  late AudioPlayer _player;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _player.setAsset("assets/sample.mp3"); // pastikan file ada di assets
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _playPause() {
    setState(() {
      if (isPlaying) {
        _player.pause();
      } else {
        _player.play();
      }
      isPlaying = !isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: const Center(
        child: Text(
          "Pemutar Musik",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        color: Colors.black54,
        child: Row(
          children: [
            const Expanded(
              child: Icon(Icons.shuffle, color: Colors.white),
            ),
            const Expanded(
              child: Icon(Icons.skip_previous, color: Colors.white),
            ),
            Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: IconButton(
                icon: Icon(
                  isPlaying
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill,
                  color: Colors.white,
                  size: 50,
                ),
                onPressed: _playPause,
              ),
            ),
            const Expanded(
              child: Icon(Icons.skip_next, color: Colors.white),
            ),
            const Expanded(
              child: Icon(Icons.repeat, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
