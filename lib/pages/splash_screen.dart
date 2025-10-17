import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// SplashScreen menampilkan animasi pembuka aplikasi Netflix Mini
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  /// Durasi splash screen sebelum berpindah (dalam detik)
  static const int splashDuration = 5;

  @override
  void initState() {
    super.initState();

    // Timer untuk berpindah ke halaman login setelah durasi selesai
    Timer(const Duration(seconds: splashDuration), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animasi Lottie
            SizedBox(
              width: 200,
              height: 200,
              child: Lottie.asset(
                'assets/netflix_logo.json',
                fit: BoxFit.contain,
                repeat: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
