import 'package:btth1/features/splash/presentation/pages/splash_screen.dart';
import 'package:flutter/material.dart';

class JobspotApp extends StatelessWidget {
  const JobspotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jobspot',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
