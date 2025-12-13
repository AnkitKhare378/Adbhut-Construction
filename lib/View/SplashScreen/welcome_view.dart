import 'dart:async';
import 'package:flutter/material.dart';
import '../web_view.dart';

class WelcomeSplashScreen extends StatefulWidget {
  const WelcomeSplashScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeSplashScreen> createState() => _WelcomeSplashScreenState();
}

class _WelcomeSplashScreenState extends State<WelcomeSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    debugPrint("🔄 WelcomeSplashScreen initState called");

    try {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1500),
      );

      _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
      );

      _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeIn),
      );

      _controller.forward();

      Timer(const Duration(seconds: 3), () {
        debugPrint("⏳ Timer finished, navigating to SplashView");

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const WebLoginScreen()),
        );
      });
    } catch (e, stackTrace) {
      print(e);
    }
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF1a1816),
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/img.png',
                  width: 230,
                  height: 230,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
