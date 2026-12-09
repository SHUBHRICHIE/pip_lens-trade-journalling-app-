import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const PipLens());
}

class PipLens extends StatelessWidget {

  const PipLens({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'Pip Lens',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),

      home: const SplashScreen(),

    );
  }
}