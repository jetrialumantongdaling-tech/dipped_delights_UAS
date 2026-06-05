import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:my_first_app/app_theme.dart';
import 'package:my_first_app/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const DippedDelightsApp());
}

class DippedDelightsApp extends StatelessWidget {
  const DippedDelightsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dipped Delights',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      // Buka dengan SplashScreen, lalu auto-navigate ke
      // MainNavigationWrapper (yang sudah berisi Provider)
      home: const SplashScreen(),
    );
  }
}