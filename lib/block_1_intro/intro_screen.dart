import 'dart:async';
import 'package:flutter/material.dart';

class FizzIntroScreen extends StatefulWidget {
  final VoidCallback? onGetStarted;

  const FizzIntroScreen({super.key, this.onGetStarted});

  @override
  State<FizzIntroScreen> createState() => _FizzIntroScreenState();
}

class _FizzIntroScreenState extends State<FizzIntroScreen>
    with SingleTickerProviderStateMixin {
  double _progress = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 60), (timer) {
      if (!mounted) return;
      setState(() {
        if (_progress < 1.0) {
          _progress = (_progress + 0.03).clamp(0.0, 1.0);
        } else {
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isReady = _progress >= 1.0;

    return Scaffold(
      backgroundColor: const Color(0xFF060714),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.35),
            radius: 1.15,
            colors: [
              Color(0xFF1A1548),
              Color(0xFF0A0B22),
              Color(0xFF050611),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              children: [
                const SizedBox(height: 16),
                // Top Crown + Play Glow Emblem
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF4A7BFF).withOpacity(0.55),
                            blurRadius: 48,
                            spreadRadius: 8,
                          ),
                          BoxShadow(
                            color: const Color(0xFFFF7A2F).withOpacity(0.35),
                            blurRadius: 36,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(
                          Icons.workspace_premium,
                          color: Color(0xFFFFC93C),
                          size: 38,
                        ),
                        Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 76,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Title: FIZZ AI Studio
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                    children: [
                      TextSpan(
                        text: 'FIZZ AI ',
                        style: TextStyle(color: Colors.white),
                      ),
                      TextSpan(
                        text: 'Studio',
                        style: TextStyle(color: Color(0xFFFF8A4C)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Imagine · Edit · Create',
                  style: TextStyle(
                    color: Color(0xFFD8DCFF),
                    fontSize: 15,
                    letterSpacing: 0.6,
                  ),
                ),
                const Spacer(),
                // Center Reel & Clapperboard Neon Badge
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: const Color(0xFF0E112B).withOpacity(0.85),
                    border: Border.all(
                      color: const Color(0xFF42A5F5).withOpacity(0.5),
                      width: 1.4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF2979FF).withOpacity(0.35),
                        blurRadius: 28,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      Icon(Icons.album, size: 74, color: Color(0xFFB39DDB)),
                      Icon(Icons.movie_filter, size: 84, color: Color(0xFFFF9E40)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Next-Gen AI Story & Video Studio',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                  ),
                ),
                const Spacer(),
                // Big Get Started Button above Loading Bar
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF1E88E5),
                          Color(0xFF7C4DFF),
                          Color(0xFFFF7043),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF448AFF).withOpacity(0.55),
                          blurRadius: 20,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: widget.onGetStarted,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.rocket_launch_rounded, color: Colors.white),
                          SizedBox(width: 10),
                          Text(
                            'Get Started',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Loading Bar + Text
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: _progress,
                    minHeight: 10,
                    backgroundColor: Colors.white12,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF7C4DFF),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isReady
                      ? 'Ready — Tap Get Started'
                      : 'Loading... ${(_progress * 100).toInt()}%',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
