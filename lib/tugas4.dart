import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // method pembuat kotak
  Container _kotakUji(Color warna, double tinggi, String teks) {
    return Container(
      width: double.infinity,
      height: tinggi,
      color: warna,
      alignment: Alignment.center,
      child: Text(
        teks,
        style: const TextStyle(fontSize: 30, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flexible and Expanded',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flexible and Expanded'),
        ),
        body: Column(
          children: [
            // Normal -> tinggi fix
            _kotakUji(Colors.amber, 150, 'Normal'),

            // Flexible -> flex 1, ikut proporsi ruang kosong
            Flexible(
              fit: FlexFit.tight,
              flex: 1,
              child: _kotakUji(Colors.green, 100, 'Flexible'),
            ),

            // Expanded -> flex 1, otomatis isi sisa ruang
            Expanded(
              flex: 1,
              child: _kotakUji(Colors.blue, 250, 'Expanded'),
            ),
          ],
        ),
      ),
    );
  }
}
