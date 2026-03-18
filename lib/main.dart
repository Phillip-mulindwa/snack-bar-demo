import 'package:flutter/material.dart';
import 'package:snackbar_demo/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snackbar-demo',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

