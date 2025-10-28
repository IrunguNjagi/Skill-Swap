import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart'; // make sure you're using GoRouter

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Fade animation for smooth entry
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    _fadeController.forward();

    // Delay before redirecting to next page
    Timer(const Duration(seconds: 3), () {
      if (mounted) context.go('/onboarding'); // change this route as needed
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFCE32),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Skill',
                  style: GoogleFonts.grenzeGotisch(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF924B72),
                  ),
                ),
                Text(
                  'swap',
                  style: GoogleFonts.grenzeGotisch(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF8B8585),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 96),
            const Center(
              child: CircularProgressIndicator(color: Colors.black),
            ),
            const SizedBox(height: 16),
            Text(
              'Loading...',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
