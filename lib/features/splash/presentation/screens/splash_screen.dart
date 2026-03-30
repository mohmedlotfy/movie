import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000), // Pure black for premium feel
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ZoomIn(
                  duration: const Duration(milliseconds: 800),
                  child: Hero(
                    tag: 'logo',
                    child: Center(
                      child: Image.network(
                        'https://raw.githubusercontent.com/The1000y/movie_app/main/assets/images/logo_app.png',
                        width: 200,
                        errorBuilder: (context, error, stackTrace) => const Icon(
                          Icons.movie_filter,
                          size: 100,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 1200),
                onFinish: (direction) {
                  Future.delayed(const Duration(seconds: 2), () {
                    if (context.mounted) {
                      final bool isLoggedIn = FirebaseAuth.instance.currentUser != null;
                      Navigator.pushReplacementNamed(
                        context,
                        isLoggedIn ? AppRouter.mainWrapper : AppRouter.onboarding,
                      );
                    }
                  });
                },
                duration: const Duration(milliseconds: 800),
                child: Column(
                  children: [
                    Image.network(
                      'https://raw.githubusercontent.com/The1000y/movie_app/main/assets/images/route_logo.png',
                      height: 60,
                      errorBuilder: (context, error, stackTrace) => const Text(
                        "ROUTE",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Image.network(
                      'https://raw.githubusercontent.com/The1000y/movie_app/main/assets/images/Supervised%20by%20Mohamed%20Nabil.png',
                      height: 25,
                      errorBuilder: (context, error, stackTrace) => const Text(
                        "Supervised by Mohamed Nabil",
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
