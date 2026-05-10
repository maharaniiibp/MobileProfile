import 'package:flutter/material.dart';
import 'screens/halaman_profil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF0F4FF),
      ),
      home: const HalamanProfil(),
      debugShowCheckedModeBanner: false,
    );
  }
}