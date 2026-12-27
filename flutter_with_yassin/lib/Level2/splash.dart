import 'package:flutter/material.dart';
import 'package:flutter_with_yassin/Level2/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3)).then((v) {
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: ((context) {
              return HomeScreen();
            }),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SizedBox(
          width: double.infinity,
          child: Image.asset("assets/splash.png"),
        ),
      ),
    );
  }
}
