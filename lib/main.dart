import 'package:flutter/material.dart';
// Ganti dengan path ke file navigasi Anda
import 'package:praktikum/navigationBar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Navigasi Sederhana',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Memulai aplikasi dengan MainNavigator
      home: const MainNavigator(),
      debugShowCheckedModeBanner: false,
    );
  }
}