import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const KaBarNewsApp());
}

class KaBarNewsApp extends StatelessWidget {
  const KaBarNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KaBar News',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}