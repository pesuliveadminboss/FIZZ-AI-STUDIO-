import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class Locker360Viewer extends StatefulWidget {
  final String characterName;
  final String roleTitle;
  final String ethnicity;
  final String beastMode;
  final String outfitName;
  final String vfxTemplate;
  final Color accentColor;
  final String? assetImagePath;

  const Locker360Viewer({
    super.key,
    required this.characterName,
    required this.roleTitle,
    required this.ethnicity,
    required this.beastMode,
    required this.outfitName,
    required this.vfxTemplate,
    this.accentColor = const Color(0xFF00E5FF),
    this.assetImagePath,
  });

  @override
  State<Locker360Viewer> createState() => _Locker360ViewerState();
}

class _Locker360ViewerState extends State<Locker360Viewer> {
  double _yawDeg = 0;
  double _pitchDeg = 0;
  bool _autoSpin = true;
  Timer? _spinTimer;

  @override
  void initState() {
    super.initState();
    _startAutoSpin();
  }

  void _startAutoSpin() {
    _spinTimer?.cancel();
    if (!_autoSpin) return;
    _spinTimer = Timer.periodic(const Duration(milliseconds: 45), (_) {
      if (!mounted || !_autoSpin) return;
      setState(() {
        _yawDeg = (_yawDeg + 1.4) % 360;
      });
    });
  }

  @override
  void dispose() {
    _spinTimer?.cancel();
    super.dispose();
  }

  String get _angleLabel {
    final norm = (_yawDeg % 360 + 360) % 360;
    if (norm < 45 || norm >= 315) return 'FRONT ${norm.toStringAsFixed(0)}°';
    if (norm < 135) return 'RIGHT ${norm.toStringAsFixed(0)}°';
    if (norm < 225) return 'BACK ${norm.toStringAsFixed(0)}°';
    return 'LEFT ${norm.toStringAsFixed(0)}°';
  }

  @override
  Widget build(BuildContext context) {
    final radY = _yawDeg * math.pi / 180;
    final radX = _pitchDeg * math.pi / 180;

    final matrix = Matrix4.identity()
      ..setEntry(3, 2, 0.0014)
      ..rotateY(radY)
      ..rotateX(radX);

    return Container(
      height: 360,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: RadialGradient(
          center: const Alignment(0, -0.15),
          radius: 1.05,
          colors: [
            widget.accentColor.withOpacity(0.28),
            const Color(0xFF101322),
            const Color(0xFF070911),
          ],
        ),
        border: Border.all(color: widget.accentColor.withOpacity(0.55), width: 1.4),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onPanStart: (_) {
                _autoSpin = false;
                _spinTimer?.cancel();
              },
              onPanUpdate: (details) {
                setState(() {
                  _yawDeg = (_yawDeg + details.delta.dx * 0.9) % 360;
                  _pitchDeg = (_pitchDeg - details.delta.dy * 0.35).clamp(-18, 18);
                });
              },
              child: Center(
                child: Transform(
                  alignment: Alignment.center,
                  transform: matrix,
                  child: _CharacterStageCard(
                    name: widget.characterName,
                    role: widget.roleTitle,
                    ethnicity: widget.ethnicity,
                    beastMode: widget.beastMode,
                    outfit: widget.outfitName,
                    vfx: widget.vfxTemplate,
                    accent: widget.accentColor,
                    assetImagePath: widget.assetImagePath,
                    isBackSide: ((_yawDeg % 360 + 360) % 360) > 90 &&
                        ((_yawDeg % 360 + 360) % 360) < 270,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            left: 12,
            child: _Badge(text: _angleLabel, color: widget.accentColor),
          ),
          Positioned(
            top: 10,
            right: 12,
            child: _Badge(text: 'VFX: ${widget.vfxTemplate}', color: Colors.amberAccent),
          ),
          Positioned(
            bottom: 10,
            left: 12,
            right: 12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ActionChip(
                  avatar: Icon(
                    _autoSpin ? Icons.pause_circle : Icons.play_circle,
                    size: 18,
                  ),
                  label: Text(_autoSpin ? 'Auto 360° ON' : 'Auto 360°'),
                  onPressed: () {
                    setState(() => _autoSpin = !_autoSpin);
                    _startAutoSpin();
                  },
                ),
                ActionChip(
                  avatar: const Icon(Icons.refresh, size: 18),
                  label: const Text('Reset'),
                  onPressed: () {
                    setState(() {
                      _yawDeg = 0;
                      _pitchDeg = 0;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CharacterStageCard extends StatelessWidget {
  final String name;
  final String role;
  final String ethnicity;
  final String beastMode;
  final String outfit;
  final String vfx;
  final Color accent;
  final String? assetImagePath;
  final bool isBackSide;

  const _CharacterStageCard({
    required this.name,
    required this.role,
    required this.ethnicity,
    required this.beastMode,
    required this.outfit,
    required this.vfx,
    required this.accent,
    required this.assetImagePath,
    required this.isBackSide,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 235,
      height: 270,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: const Color(0xFF171C30),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(0.45),
            blurRadius: 28,
            spreadRadius: 2,
          ),
        ],
        border: Border.all(color: accent.withOpacity(0.8), width: 1.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (assetImagePath != null && assetImagePath!.isNotEmpty)
              Image.asset(
                assetImagePath!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _FallbackCharacterArt(
                  name: name,
                  role: role,
                  beastMode: beastMode,
                  accent: accent,
                ),
              )
            else
              _FallbackCharacterArt(
                name: name,
                role: role,
                beastMode: beastMode,
                accent: accent,
              ),
            if (isBackSide)
              Container(
                color: Colors.black.withOpacity(0.72),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shield_outlined, color: accent, size: 46),
                    const SizedBox(height: 8),
                    Text(
                      'BACK RIG • $outfit',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.88), Colors.transparent],
                  ),
                ),
                child: Text(
                  '$name • $role\n$ethnicity • $beastMode',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FallbackCharacterArt extends StatelessWidget {
  final String name;
  final String role;
  final String beastMode;
  final Color accent;

  const _FallbackCharacterArt({
    required this.name,
    required this.role,
    required this.beastMode,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final icon = switch (beastMode.toLowerCase()) {
      'lion' => Icons.pets,
      'tiger' => Icons.pets,
      'wolf' => Icons.pets,
      'monkey' => Icons.face_retouching_natural,
      _ => Icons.person_pin,
    };

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 56,
          backgroundColor: accent.withOpacity(0.22),
          child: Icon(icon, size: 68, color: accent),
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          role,
          style: TextStyle(color: accent, fontSize: 13),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color color;

  const _Badge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.65),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.7)),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700),
      ),
    );
  }
}
