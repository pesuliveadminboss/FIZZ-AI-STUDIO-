import 'dart:async';
import 'dart:math' as math;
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
  late final AnimationController _glowCtrl;

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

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
    _glowCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isReady = _progress >= 1.0;

    return Scaffold(
      backgroundColor: const Color(0xFF040511),
      body: AnimatedBuilder(
        animation: _glowCtrl,
        builder: (context, _) {
          return CustomPaint(
            painter: _NeonStudioBackdropPainter(phase: _glowCtrl.value),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                child: Column(
                  children: [
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 165,
                      width: 240,
                      child: CustomPaint(
                        painter: _CrownPlayEmblemPainter(phase: _glowCtrl.value),
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          height: 1.08,
                          letterSpacing: 0.6,
                        ),
                        children: [
                          TextSpan(
                            text: 'FIZZ AI\nStudio ',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: 'Pro',
                            style: TextStyle(color: Color(0xFFFF844B)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Imagine · Edit · Create',
                      style: TextStyle(
                        color: Color(0xFFE5E7FF),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 185,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _ReelAndClapperPainter(phase: _glowCtrl.value),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Next-Gen AI Video\nEditing Experience',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.3,
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF1E88E5),
                              Color(0xFF8E24AA),
                              Color(0xFFFF7043),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF536DFE).withValues(alpha: 0.6),
                              blurRadius: 22,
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
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.rocket_launch_rounded, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                'Get Started',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      height: 14,
                      width: double.infinity,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: const Color(0xFF7C4DFF).withValues(alpha: 0.6),
                          width: 1.2,
                        ),
                        color: const Color(0xFF141133),
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: _progress.clamp(0.05, 1.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFF6D42),
                                  Color(0xFFD500F9),
                                  Color(0xFF2979FF),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isReady ? 'Ready — Tap Get Started' : 'Loading...',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NeonStudioBackdropPainter extends CustomPainter {
  final double phase;
  _NeonStudioBackdropPainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF12082E),
            Color(0xFF06071B),
            Color(0xFF040511),
          ],
        ).createShader(rect),
    );

    void glowOrb(Offset c, double r, Color color) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [color.withValues(alpha: 0.34), color.withValues(alpha: 0.0)],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }

    glowOrb(Offset(size.width * 0.5, size.height * 0.22), size.width * 0.65, const Color(0xFF9C27B0));
    glowOrb(Offset(size.width * 0.35, size.height * 0.68), size.width * 0.6, const Color(0xFF2979FF));
    glowOrb(Offset(size.width * 0.78, size.height * 0.65), size.width * 0.45, const Color(0xFFFF6D00));
  }

  @override
  bool shouldRepaint(covariant _NeonStudioBackdropPainter oldDelegate) =>
      oldDelegate.phase != phase;
}

class _CrownPlayEmblemPainter extends CustomPainter {
  final double phase;
  _CrownPlayEmblemPainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.58);
    final rot = phase * math.pi * 2;

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        colors: [
          Color(0xFFFF6D42),
          Color(0xFFFF00E5),
          Color(0xFF2979FF),
          Color(0xFFFF6D42),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: 78));

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rot * 0.25);
    canvas.drawArc(
      Rect.fromCenter(center: Offset.zero, width: 170, height: 118),
      -0.8,
      3.9,
      false,
      arcPaint,
    );
    canvas.restore();

    final playPath = Path()
      ..moveTo(center.dx - 34, center.dy - 40)
      ..lineTo(center.dx + 46, center.dy)
      ..lineTo(center.dx - 34, center.dy + 40)
      ..close();

    canvas.drawPath(
      playPath,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFF5E7E), Color(0xFFB388FF), Color(0xFFFF9100)],
        ).createShader(playPath.getBounds()),
    );

    final crown = Path()
      ..moveTo(center.dx + 12, center.dy - 36)
      ..lineTo(center.dx + 18, center.dy - 66)
      ..lineTo(center.dx + 34, center.dy - 50)
      ..lineTo(center.dx + 50, center.dy - 70)
      ..lineTo(center.dx + 56, center.dy - 36)
      ..close();

    canvas.drawPath(crown, Paint()..color = const Color(0xFFFFC107));
  }

  @override
  bool shouldRepaint(covariant _CrownPlayEmblemPainter oldDelegate) =>
      oldDelegate.phase != phase;
}

class _ReelAndClapperPainter extends CustomPainter {
  final double phase;
  _ReelAndClapperPainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final baseY = size.height * 0.72;

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.52, baseY + 12),
        width: size.width * 0.92,
        height: 54,
      ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..shader = const LinearGradient(
          colors: [Color(0xFF2979FF), Color(0xFFE040FB), Color(0xFFFF6D00)],
        ).createShader(Rect.fromLTWH(0, baseY - 20, size.width, 80)),
    );

    final clapperRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.43, size.height * 0.34, size.width * 0.40, size.height * 0.42),
      const Radius.circular(12),
    );
    canvas.drawRRect(clapperRect, Paint()..color = const Color(0xFF1A1B2E));
    canvas.drawRRect(
      clapperRect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0xFF64B5F6),
    );

    final topBar = Path()
      ..moveTo(size.width * 0.41, size.height * 0.34)
      ..lineTo(size.width * 0.84, size.height * 0.16)
      ..lineTo(size.width * 0.88, size.height * 0.25)
      ..lineTo(size.width * 0.45, size.height * 0.43)
      ..close();
    canvas.drawPath(topBar, Paint()..color = const Color(0xFFE0E0E0));

    final reelCenter = Offset(size.width * 0.31, size.height * 0.58);
    const reelR = 54.0;
    canvas.drawCircle(
      reelCenter,
      reelR,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFF9575CD), Color(0xFF311B92)],
        ).createShader(Rect.fromCircle(center: reelCenter, radius: reelR)),
    );
    canvas.drawCircle(reelCenter, 12, Paint()..color = const Color(0xFF0A0B22));
    for (int i = 0; i < 6; i++) {
      final a = (i * math.pi / 3) + (phase * math.pi * 0.5);
      canvas.drawCircle(
        Offset(reelCenter.dx + math.cos(a) * 30, reelCenter.dy + math.sin(a) * 30),
        10,
        Paint()..color = const Color(0xFF0A0B22),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ReelAndClapperPainter oldDelegate) =>
      oldDelegate.phase != phase;
}
