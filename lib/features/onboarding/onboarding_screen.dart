import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFCE32),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
            child: Container(
              height: 260,
              width: 253,
              child: Image.asset(
                'assets/images/EMOTICONS SKILLS SWAP.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Text(
            'Lets Get \n Started!',
            style: GoogleFonts.poppins(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 8, 8, 8),
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Discover and exchange skills with others!',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 20,
              color: Color.fromARGB(255, 0, 0, 0),
            ),
          ),
          SizedBox(height: 18),
          GestureDetector(
            onTap: () => context.push('/signup'),
            child: Container(
              alignment: Alignment.center,
              height: 58,
              width: 345,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey,
              ),
              child: (Text(
                'Join now',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: Colors.white,
                ),
              )),
            ),
          ),
        ],
      ),
    );
  }
}


/*
bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: () => context.push('/signup'),
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: const Text(
            'Get Started',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),*/