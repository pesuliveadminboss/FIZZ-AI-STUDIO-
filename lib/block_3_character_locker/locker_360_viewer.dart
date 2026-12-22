import 'package:flutter/material.dart';

class Locker360Viewer extends StatefulWidget {
  final String displayName;
  final String role;
  final String ethnicityKey;
  final String beastHeadKey;
  final String skinToneKey;
  final String outfitTitle;
  final Color outfitColor;
  final String? glbAssetPath;

  const Locker360Viewer({
    super.key,
    required this.displayName,
    required this.role,
    required this.ethnicityKey,
    required this.beastHeadKey,
    required this.skinToneKey,
    required this.outfitTitle,
    required this.outfitColor,
    this.glbAssetPath,
  });

  @override
  State<Locker360Viewer> createState() => _Locker360ViewerState();
}

class _Locker360ViewerState extends State<Locker360Viewer> {
  double _yawDegrees = 0;
  double _pitch = 0;

  String get _facingLabel {
    final norm = ((_yawDegrees % 360) + 360) % 360;
    if (norm < 35 || norm >= 325) return 'FRONT 0°';
    if (norm < 125) return 'RIGHT 90°';
    if (norm < 215) return 'BACK 180°';
    return 'LEFT 270°';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _yawDegrees = (_yawDegrees + details.delta.dx * 1.4) % 360;
          _pitch = (_pitch - details.delta.dy * 0.004).clamp(-0.25, 0.25);
        });
      },
      onDoubleTap: () {
        setState(() {
          _yawDegrees = 0;
          _pitch = 0;
        });
      },
      child: Container(
        height: 238,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A2342), Color(0xFF090D1A)],
          ),
          border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.45)),
        ),
        child: Stack(
          children: [
            Center(
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0015)
                  ..rotateX(_pitch)
                  ..rotateY(_yawDegrees * 3.14159265 / 180),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.outfitColor.withOpacity(0.28),
                        border: Border.all(color: const Color(0xFF00E5FF), width: 1.5),
                      ),
                      child: Icon(
                        widget.beastHeadKey == 'none'
                            ? Icons.face_retouching_natural
                            : Icons.pets,
                        size: 38,
                        color: const Color(0xFFFFD54F),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: 84,
                      height: 82,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: LinearGradient(
                          colors: [
                            widget.outfitColor,
                            widget.outfitColor.withOpacity(0.55),
                          ],
                        ),
                      ),
                      child: const Icon(Icons.accessibility_new, size: 50, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '360° $_facingLabel',
                  style: const TextStyle(fontSize: 9, color: Color(0xFF80DEEA), fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: Text(
                'Drag to rotate • ${widget.ethnicityKey} • ${widget.beastHeadKey}',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 9, color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
