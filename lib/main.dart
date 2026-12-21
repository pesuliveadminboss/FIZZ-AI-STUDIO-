import 'package:flutter/material.dart';
import 'block_1_intro_onboarding/intro_screen.dart';

void main() {
  runApp(const FizzAiStudioApp());
}

class FizzAiStudioApp extends StatelessWidget {
  const FizzAiStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FIZZ AI Studio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF060714),
      ),
      home: FizzIntroScreen(
        onGetStarted: () {},
      ),
    );
  }
}
