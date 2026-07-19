import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const LKPDApp());
}

class LKPDApp extends StatelessWidget {
  const LKPDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LKPD Interaktif',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
      },
    );
  }
}
