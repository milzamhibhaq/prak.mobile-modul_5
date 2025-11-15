import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo SizedBox & Spacer',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Demo Spacer'),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Row(
            children: [
              kotakUji(Colors.amber),
              const Spacer(flex: 1), // jarak kecil
              SizedBox(
                width: 100,
                height: 100,
                child: kotakUji(Colors.green), // kotak hijau lebih besar
              ),
              const Spacer(flex: 2), // jarak lebih besar
              kotakUji(Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fungsi untuk membuat kotak berwarna
Container kotakUji(Color warna) {
  return Container(height: 75, width: 75, color: warna);
}
