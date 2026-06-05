import 'dart:async';
import 'package:flutter/material.dart';
import 'package:my_first_app/main_navigation.dart'; // ← FIX: bukan home_screen.dart

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            // FIX 1: Tujuan navigate → MainNavigationWrapper (bukan HomeScreen)
            // FIX 2: Parameter tidak boleh duplikat '_', gunakan nama berbeda
            pageBuilder: (ctx, anim, secondAnim) =>
                const MainNavigationWrapper(),
            transitionsBuilder: (ctx, animation, secondAnim, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Image.asset(
            'assets/icon_app.png',
            width: MediaQuery.of(context).size.width * 0.5,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.image_not_supported_outlined,
                      color: Colors.white54, size: 64),
                  SizedBox(height: 12),
                  Text(
                    'assets/icon_app.png\ntidak ditemukan',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}