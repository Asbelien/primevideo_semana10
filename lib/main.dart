
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
 
void main() {
  runApp(const PrimeVideoApp());
}
 
class PrimeVideoApp extends StatelessWidget {
  const PrimeVideoApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prime Video',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0F171E),
        fontFamily: 'Arial',
      ),
      home: const HomeScreen(),
    );
  }
}
 