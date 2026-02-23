import 'package:flutter/material.dart';
import 'package:meditation_app/presentation/pages/history/history_page.dart';
import 'package:meditation_app/presentation/pages/home/home_page.dart';
import 'package:meditation_app/presentation/pages/onboarding/onboarding_page.dart';
import 'package:meditation_app/presentation/pages/paywall/paywall_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meditation app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage()
    );
  }
}
