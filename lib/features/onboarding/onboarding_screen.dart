import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      _OnboardingPage(
        image: 'https://cdn-icons-png.flaticon.com/512/921/921347.png',
        title: 'Share Your Skills',
        subtitle: 'Teach others what you know and grow your network.',
      ),
      _OnboardingPage(
        image: 'https://cdn-icons-png.flaticon.com/512/4202/4202843.png',
        title: 'Learn from Others',
        subtitle: 'Find people eager to teach you new skills.',
      ),
      _OnboardingPage(
        image: 'https://cdn-icons-png.flaticon.com/512/1027/1027129.png',
        title: 'Build a Community',
        subtitle: 'Connect, collaborate, and exchange knowledge.',
      ),
    ];

    return Scaffold(
      body: PageView.builder(
        itemCount: pages.length,
        itemBuilder: (_, i) => pages[i],
      ),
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
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const _OnboardingPage({
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(image, height: 220),
            const SizedBox(height: 40),
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[700],
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
