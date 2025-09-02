// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/monetization_screen.dart'; // हमारी स्क्रीन को इम्पोर्ट करें

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube Monetization UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Roboto',
      ),
      home: const MonetizationScreen(), // यहाँ हमारी स्क्रीन का नाम आएगा
      debugShowCheckedModeBanner: false,
    );
  }
}