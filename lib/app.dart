// Date: 2026-01-17
// Returns the MaterialApp.
// Defines the app-wide configuration such as theme, routing, home screen, etc.

import 'package:flutter/material.dart';
import 'pages/home.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}