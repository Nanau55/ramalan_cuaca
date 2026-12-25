import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AwanKuApp());
}

class AwanKuApp extends StatelessWidget {
  const AwanKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AwanKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Daftar bisa digeser pakai mouse di desktop
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: PointerDeviceKind.values.toSet(),
      ),
      home: const SplashScreen(),
    );
  }
}