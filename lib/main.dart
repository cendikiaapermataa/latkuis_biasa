import 'package:flutter/material.dart';
// Ganti foodshop menjadi kuis_biasa sesuai pubspec.yaml kamu
import 'package:kuis_biasa/screen/login_screen.dart';
import 'package:kuis_biasa/screen/home_screen.dart';
import 'package:kuis_biasa/screen/detail_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "FoodShop",
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/homeScreen': (context) => const HomeScreen(),
        '/FoodDetail': (context) => const DetailScreen(),
      },
    );
  }
}
