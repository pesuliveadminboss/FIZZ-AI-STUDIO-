import 'package:flutter/material.dart';
import 'character_locker_catalog.dart';

class LockerSectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const LockerSectionCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF101322),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.4,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: const TextStyle(fontSize: 9.5, color: Colors.white54),
            ),
          ],
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class SceneTemplatePreviewCard extends StatelessWidget {
  final Map template;
  final bool selected;
  final VoidCallback onTap;

  const SceneTemplatePreviewCard({
    super.key,
    required this.template,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final start = (template['start'] as Color?) ?? const Color(0xFF3E2723);
    final end = (template['end'] as Color?) ?? const Color(0xFF1B5E20);
    final sceneType = (template['sceneType'] ?? 'village').toString();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 138,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [start, end],
          ),
          border: Border.all(
            color: selected ? const Color(0xFF00E5FF) : Colors.white12,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(
                painter: _ProceduralScenePainter(sceneType: sceneType),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.72),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            '6s VFX',
                            style: TextStyle(fontSize: 8, color: Color(0xFF80DEEA), fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (selected)
                          const Icon(Icons.check_circle, size: 14, color: Color(0xFF00E5FF)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          template['title'].toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          template['meta'].toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 9, color: Colors.white70),
                        ),
                      ],
                    ),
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

class _ProceduralScenePainter extends CustomPainter {
  final String sceneType;

  const _ProceduralScenePainter({required this.sceneType});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    if (sceneType == 'village') {
      canvas.drawCircle(
        Offset(w * 0.72, h * 0.28),
        12,
        Paint()..color = const Color(0xFFFFF176).withOpacity(0.85),
      );
      final hills = Path()
        ..moveTo(0, h * 0.65)
        ..lineTo(w * 0.35, h * 0.42)
        ..lineTo(w * 0.7, h * 0.6)
        ..lineTo(w, h * 0.45)
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..close();
      canvas.drawPath(hills, Paint()..color = const Color(0xFF1B5E20).withOpacity(0.85));
      canvas.drawRect(
        Rect.fromLTWH(w * 0.22, h * 0.54, 18, 13),
        Paint()..color = const Color(0xFFD7CCC8),
      );
      final roof = Path()
        ..moveTo(w * 0.2, h * 0.54)
        ..lineTo(w * 0.22 + 9, h * 0.45)
        ..lineTo(w * 0.22 + 20, h * 0.54)
        ..close();
      canvas.drawPath(roof, Paint()..color = const Color(0xFF8D6E63));
    } else if (sceneType == 'forest') {
      final treePaint = Paint()..color = const Color(0xFF0A2416);
      for (int i = 0; i < 4; i++) {
        final tx = w * (0.15 + i * 0.22);
        final tree = Path()
          ..moveTo(tx, h * 0.24)
          ..lineTo(tx - 14, h * 0.74)
          ..lineTo(tx + 14, h * 0.74)
          ..close();
        canvas.drawPath(tree, treePaint);
      }
      canvas.drawRect(
        Rect.fromLTWH(0, h * 0.58, w, 12),
        Paint()..color = Colors.white.withOpacity(0.18),
      );
    } else if (sceneType == 'rain') {
      canvas.drawCircle(
        Offset(w * 0.25, h * 0.3),
        7,
        Paint()..color = const Color(0xFFFFEE58).withOpacity(0.8),
      );
      final rainPaint = Paint()
        ..color = const Color(0xFF80DEEA).withOpacity(0.55)
        ..strokeWidth = 1.2;
      for (int i = 0; i < 10; i++) {
        final rx = w * (0.08 + i * 0.09);
        final ry = (i % 3) * 14.0 + 10;
        canvas.drawLine(Offset(rx, ry), Offset(rx - 4, ry + 14), rainPaint);
      }
    } else if (sceneType == 'desert') {
      final dune = Path()
        ..moveTo(0, h * 0.62)
        ..quadraticBezierTo(w * 0.4, h * 0.42, w * 0.75, h * 0.62)
        ..quadraticBezierTo(w * 0.9, h * 0.68, w, h * 0.56)
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..close();
      canvas.drawPath(dune, Paint()..color = const Color(0xFFFFB74D).withOpacity(0.65));
    } else if (sceneType == 'royal') {
      final pillarPaint = Paint()..color = const Color(0xFFFFD54F).withOpacity(0.55);
      canvas.drawRect(Rect.fromLTWH(w * 0.16, h * 0.2, 8, h * 0.65), pillarPaint);
      canvas.drawRect(Rect.fromLTWH(w * 0.76, h * 0.2, 8, h * 0.65), pillarPaint);
    } else {
      final starPaint = Paint()..color = Colors.white70;
      canvas.drawCircle(Offset(w * 0.2, h * 0.25), 1.5, starPaint);
      canvas.drawCircle(Offset(w * 0.5, h * 0.18), 1.8, starPaint);
      canvas.drawCircle(Offset(w * 0.82, h * 0.32), 1.4, starPaint);
      canvas.drawCircle(
        Offset(w * 0.68, h * 0.44),
        14,
        Paint()..color = const Color(0xFF4DD0E1).withOpacity(0.45),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ProceduralScenePainter old) {
    return old.sceneType != sceneType;
  }
}

class OutfitPreviewCard extends StatelessWidget {
  final Map outfit;
  final bool selected;
  final VoidCallback onTap;

  const OutfitPreviewCard({
    super.key,
    required this.outfit,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = (outfit['color'] as Color?) ?? const Color(0xFF283593);
    final accent = (outfit['accent'] as Color?) ?? const Color(0xFF80DEEA);
    final style = (outfit['style'] ?? 'suit').toString();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 112,
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: const Color(0xFF0E1322),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? const Color(0xFF00E5FF) : Colors.white12,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      color.withOpacity(0.32),
                      const Color(0xFF13192C),
                    ],
                  ),
                ),
                child: CustomPaint(
                  painter: _OutfitArtPainter(
                    style: style,
                    primaryColor: color,
                    accentColor: accent,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              outfit['title'].toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              outfit['fit'].toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 9, color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}

class _OutfitArtPainter extends CustomPainter {
  final String style;
  final Color primaryColor;
  final Color accentColor;

  const _OutfitArtPainter({
    required this.style,
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final bodyPaint = Paint()..color = primaryColor;
    final trimPaint = Paint()..color = accentColor;

    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx, 11), width: 10, height: 10),
      3.14,
      3.14,
      false,
      Paint()
        ..color = Colors.white54
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    if (style == 'saree') {
      final path = Path()
        ..moveTo(cx - 16, 18)
        ..lineTo(cx + 16, 18)
        ..lineTo(cx + 28, size.height - 6)
        ..lineTo(cx - 28, size.height - 6)
        ..close();
      canvas.drawPath(path, bodyPaint);
      canvas.drawLine(
        Offset(cx - 20, 28),
        Offset(cx + 24, size.height - 10),
        Paint()
          ..color = accentColor
          ..strokeWidth = 3.2,
      );
      return;
    }

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - 18, 18, 36, size.height - 24),
      const Radius.circular(6),
    );
    canvas.drawRRect(rect, bodyPaint);

    if (style == 'suit') {
      canvas.drawLine(
        Offset(cx, 18),
        Offset(cx, size.height - 8),
        Paint()
          ..color = Colors.white70
          ..strokeWidth = 2,
      );
    } else if (style == 'sherwani' || style == 'kurta') {
      canvas.drawRect(Rect.fromLTWH(cx - 2, 18, 4, size.height - 24), trimPaint);
    } else {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(cx - 14, 26, 28, 12),
          const Radius.circular(3),
        ),
        Paint()..color = accentColor.withOpacity(0.45),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _OutfitArtPainter old) {
    return old.style != style ||
        old.primaryColor != primaryColor ||
        old.accentColor != accentColor;
  }
}

class LockerViewerPanel extends StatelessWidget {
  final String buildValue;
  final String heightValue;
  final TextEditingController nameCtrl;
  final String roleValue;
  final String baseValue;
  final String eraValue;
  final String emotionValue;
  final String skinToneKey;
  final Color? outfitColor;
  final String? outfitStyle;
  final String? outfitTitle;
  final List roleOptions;
  final Function onBuildChanged;
  final Function onHeightChanged;
  final Function onRoleChanged;
  final Function onSkinToneChanged;
  final VoidCallback? onContinueSave;

  const LockerViewerPanel({
    super.key,
    required this.buildValue,
    required this.heightValue,
    required this.nameCtrl,
    required this.roleValue,
    this.baseValue = 'Men',
    this.eraValue = 'Traditional',
    this.emotionValue = 'Brave',
    this.skinToneKey = 'brown',
    this.outfitColor,
    this.outfitStyle,
    this.outfitTitle,
    required this.roleOptions,
    required this.onBuildChanged,
    required this.onHeightChanged,
    required this.onRoleChanged,
    required this.onSkinToneChanged,
    this.onContinueSave,
  });

  @override
  Widget build(BuildContext context) {
    final options = [];
    for (final item in roleOptions) {
      final text = item.toString();
      if (!options.contains(text)) {
        options.add(text);
      }
    }
    if (!options.contains(roleValue)) {
      options.insert(0, roleValue);
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0E1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 98,
            height: 234,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF1A2440), Color(0xFF0C1120)],
              ),
              border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.35)),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    '$eraValue • $roleValue',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8.5,
                      color: Color(0xFF80DEEA),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  child: CustomPaint(
                    painter: _LiveCharacterPainter(
                      base: baseValue,
                      era: eraValue,
                      role: roleValue,
                      emotion: emotionValue,
                      buildPreset: buildValue,
                      heightPreset: heightValue,
                      skinColor: CharacterLockerCatalog.skinColorForKey(skinToneKey),
                      outfitColor: outfitColor,
                      outfitStyle: outfitStyle,
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  decoration: const BoxDecoration(
                    color: Color(0xFF131B30),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(11)),
                  ),
                  child: Text(
                    outfitTitle ?? emotionValue,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 8.5, color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Width/Build presets',
                  style: TextStyle(fontSize: 10, color: Colors.white60),
                ),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: ['Lean', 'Fit', 'Stout / Heavy', 'Muscular'].map((b) {
                    return ChoiceChip(
                      label: Text(b, style: const TextStyle(fontSize: 9.5)),
                      selected: b == buildValue,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => onBuildChanged(b),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Height',
                  style: TextStyle(fontSize: 10, color: Colors.white60),
                ),
                Wrap(
                  spacing: 4,
                  children: ['Tall', 'Medium', 'Short'].map((h) {
                    return ChoiceChip(
                      label: Text(h, style: const TextStyle(fontSize: 9.5)),
                      selected: h == heightValue,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => onHeightChanged(h),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Skin Tone',
                  style: TextStyle(fontSize: 10, color: Colors.white60),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  children: CharacterLockerCatalog.skinTones.map((tone) {
                    final map = tone as Map;
                    final key = map['key'].toString();
                    final label = map['label'].toString();
                    final color = (map['color'] as Color?) ?? const Color(0xFFD89B6C);
                    final isSelected = key == skinToneKey;
                    return InkWell(
                      onTap: () => onSkinToneChanged(key),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF1A2B45) : const Color(0xFF121727),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected ? const Color(0xFF00E5FF) : Colors.white24,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 11,
                              height: 11,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(label, style: const TextStyle(fontSize: 9.5, color: Colors.white)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: nameCtrl,
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                  decoration: const InputDecoration(
                    isDense: true,
                    labelText: 'Custom Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField(
                  value: roleValue,
                  isDense: true,
                  dropdownColor: const Color(0xFF13182A),
                  decoration: const InputDecoration(
                    isDense: true,
                    labelText: 'Role / Archetype (100+)',
                    border: OutlineInputBorder(),
                  ),
                  items: options
                      .map(
                        (r) => DropdownMenuItem(
                          value: r.toString(),
                          child: Text(r.toString(), style: const TextStyle(fontSize: 12)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) onRoleChanged(v.toString());
                  },
                ),
                if (onContinueSave != null) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: onContinueSave,
                      icon: const Icon(Icons.arrow_forward, size: 15),
                      label: const Text(
                        'Save & Continue Next',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00ACC1),
                        foregroundColor: Colors.white,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveCharacterPainter extends CustomPainter {
  final String base;
  final String era;
  final String role;
  final String emotion;
  final String buildPreset;
  final String heightPreset;
  final Color skinColor;
  final Color? outfitColor;
  final String? outfitStyle;

  const _LiveCharacterPainter({
    required this.base,
    required this.era,
    required this.role,
    required this.emotion,
    required this.buildPreset,
    required this.heightPreset,
    required this.skinColor,
    this.outfitColor,
    this.outfitStyle,
  });

  Color _defaultOutfitColor() {
    if (outfitColor != null) return outfitColor!;
    final r = role.toLowerCase();
    if (r.contains('police')) return const Color(0xFF37474F);
    if (r.contains('doctor')) return const Color(0xFFECEFF1);
    if (r.contains('princess') || r.contains('heroine')) return const Color(0xFFC2185B);
    if (era == 'Cyber') return const Color(0xFF00BCD4);
    if (era == 'Fantasy') return const Color(0xFF7B1FA2);
    if (era == 'Vintage') return const Color(0xFF8D6E63);
    return const Color(0xFFFFB300);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    double wScale = 1.0;
    if (buildPreset == 'Lean') wScale = 0.82;
    if (buildPreset == 'Stout / Heavy') wScale = 1.24;
    if (buildPreset == 'Muscular') wScale = 1.18;

    double hScale = 1.0;
    if (heightPreset == 'Short') hScale = 0.84;
    if (heightPreset == 'Tall') hScale = 1.06;
    if (base.startsWith('Kids')) hScale *= 0.78;

    final topY = size.height * (1.0 - hScale) * 0.4 + 14;
    final outfitPaint = Paint()..color = _defaultOutfitColor();

    if (base == 'Fruits') {
      final fruitPaint = Paint()..color = const Color(0xFFE53935);
      canvas.drawCircle(Offset(cx, topY + 52), 28 * wScale, fruitPaint);
      canvas.drawRect(
        Rect.fromLTWH(cx - 2, topY + 12, 4, 14),
        Paint()..color = const Color(0xFF5D4037),
      );
      return;
    }

    final effectiveSkin = base == 'Animals' ? const Color(0xFFD99B52) : skinColor;
    final skinPaint = Paint()..color = effectiveSkin;

    canvas.drawCircle(Offset(cx, topY + 20), 15, skinPaint);

    if (base == 'Animals') {
      canvas.drawCircle(
        Offset(cx, topY + 20),
        21,
        Paint()..color = const Color(0xFF6D4C41),
      );
      canvas.drawCircle(Offset(cx, topY + 21), 14, skinPaint);
    } else if (base == 'Women' || base == 'Kids: Girls') {
      canvas.drawArc(
        Rect.fromCenter(center: Offset(cx, topY + 20), width: 36, height: 38),
        3.14,
        3.14,
        true,
        Paint()..color = const Color(0xFF1C1310),
      );
    } else if (era == 'Cyber') {
      canvas.drawRect(
        Rect.fromLTWH(cx - 16, topY + 13, 32, 6),
        Paint()..color = const Color(0xFF00E5FF),
      );
    }

    final eyePaint = Paint()
      ..color = emotion == 'Angry' ? const Color(0xFFFF5252) : const Color(0xFF111111);
    canvas.drawCircle(Offset(cx - 5, topY + 21), 2, eyePaint);
    canvas.drawCircle(Offset(cx + 5, topY + 21), 2, eyePaint);

    final torsoW = 34 * wScale;
    final torsoH = (outfitStyle == 'saree' ? 74 : 58) * hScale;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, topY + 38 + torsoH / 2),
          width: torsoW,
          height: torsoH,
        ),
        const Radius.circular(9),
      ),
      outfitPaint,
    );

    final armW = 8.5 * wScale;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - torsoW / 2 - armW - 2, topY + 40, armW, torsoH * 0.75),
        const Radius.circular(4),
      ),
      outfitPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx + torsoW / 2 + 2, topY + 40, armW, torsoH * 0.75),
        const Radius.circular(4),
      ),
      outfitPaint,
    );

    final legTop = topY + 38 + torsoH;
    final legH = (size.height - legTop - 12).clamp(14.0, 56.0);
    final legPaint = Paint()..color = const Color(0xFF263238);
    canvas.drawRect(
      Rect.fromLTWH(cx - torsoW * 0.34, legTop, torsoW * 0.25, legH),
      legPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx + torsoW * 0.09, legTop, torsoW * 0.25, legH),
      legPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _LiveCharacterPainter old) {
    return old.base != base ||
        old.era != era ||
        old.role != role ||
        old.emotion != emotion ||
        old.buildPreset != buildPreset ||
        old.heightPreset != heightPreset ||
        old.skinColor != skinColor ||
        old.outfitColor != outfitColor ||
        old.outfitStyle != outfitStyle;
  }
}

class LockerControlsPanel extends StatelessWidget {
  final String base;
  final String era;
  final String role;
  final String emotion;
  final String ageScale;
  final List roleOptions;
  final Function onBase;
  final Function onEra;
  final Function onRole;
  final Function onEmotion;
  final Function onAgeScale;

  const LockerControlsPanel({
    super.key,
    required this.base,
    required this.era,
    required this.role,
    required this.emotion,
    required this.ageScale,
    required this.roleOptions,
    required this.onBase,
    required this.onEra,
    required this.onRole,
    required this.onEmotion,
    required this.onAgeScale,
  });

  Widget _chipGroup(
    String label,
    List items,
    String active,
    Function onPick,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white60)),
        const SizedBox(height: 4),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: items.map((item) {
            final text = item.toString();
            return ChoiceChip(
              label: Text(text, style: const TextStyle(fontSize: 9.5)),
              selected: text == active,
              visualDensity: VisualDensity.compact,
              onSelected: (_) => onPick(text),
            );
          }).toList(),
        ),
        const SizedBox(height: 6),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleRoles = roleOptions.length > 12
        ? roleOptions.sublist(0, 12)
        : roleOptions;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0E1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chipGroup(
            'Base',
            ['Men', 'Women', 'Kids: Boys', 'Kids: Girls', 'Animals', 'Fruits'],
            base,
            onBase,
          ),
          _chipGroup(
            'Era & Style',
            ['Traditional', 'Modern', 'Fantasy', 'Cyber', 'Vintage'],
            era,
            onEra,
          ),
          _chipGroup('Profession / Role (Top Matches)', visibleRoles, role, onRole),
          _chipGroup(
            'Emotion & Acting',
            ['Brave', 'Smiling / Joy', 'Angry', 'Crying', 'Thinking'],
            emotion,
            onEmotion,
          ),
          _chipGroup(
            'Age & Physical Scale',
            ['Adult (100% Fit)', 'Senior', 'Teen', 'Child / Kid'],
            ageScale,
            onAgeScale,
          ),
        ],
      ),
    );
  }
}
                   
