import 'package:flutter/material.dart';
import 'package:flutter_isolate/home_screen_compute.dart';
// import 'package:flutter_isolate/home_screen_isolate.dart';

void main() {
  return runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
