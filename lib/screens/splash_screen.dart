import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0D1421),

      body: Center(

        child: TweenAnimationBuilder<double>(

          tween: Tween<double>(begin: 0.0, end: 1.0),

          duration: const Duration(milliseconds: 1200),

          curve: Curves.easeOutBack,

          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: child,
            );
          },

          child: const Column(

            mainAxisSize: MainAxisSize.min,

            children: [

              Icon(
                Icons.show_chart,
                size: 110,
                color: Colors.greenAccent,
              ),

              SizedBox(height: 20),

              Text(
                "Pip Lens",
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Trade. Track. Improve.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}