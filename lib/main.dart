import 'package:flutter/material.dart';
// import 'package:tax_app/screens/auth_screen.dart';
import 'package:tax_app/screens/pages/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tax Filing App',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
