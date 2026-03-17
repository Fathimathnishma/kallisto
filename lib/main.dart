import 'package:flutter/material.dart';
import 'package:kallisto/features/view/app_root/app_root.dart';
import 'package:kallisto/features/view/splash_screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreens(),
    );
  }
}
