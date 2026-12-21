import 'package:flutter/material.dart';
import 'character_models.dart';

class LockerPresetCombo {
  final String id;
  final String title;
  final String subtitle;
  final CharacterBaseGroup baseGroup;
  final CharacterEraStyle eraStyle;
  final String role;
  final String outfitId;
  final String outfitName;
  final String headgearId;
  final String headgearName;
  final double ageScale;
  final Color accentColor;
  final String suggestedTemplateTitle;

  const LockerPresetCombo({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.baseGroup,
    required this.eraStyle,
    required this.role,
    required this.outfitId,
    required this.outfitName,
    required this.headgearId,
    required this.headgearName,
    required this.ageScale,
    required this.accentColor,
    required this.suggestedTemplateTitle,
  });
}

/// Ready-made Character + Outfit + Template bundles for fast scene setup.
class PresetsScreen extends StatelessWidget {
  final ValueChanged<LockerPresetCombo> onApplyPreset;

  const PresetsScreen({
    super.key,
    required this.onApplyPreset,
  });

  static const List<LockerPresetCombo> defaultPresets = [
    LockerPresetCombo(
      id: 'preset_village_hero',
      title: 'Village Hero',
      subtitle: 'Kurta • Village Hat • Pan Right',
      baseGroup: CharacterBaseGroup.men,
      eraStyle: CharacterEraStyle.traditional,
      role: 'Village Brave Hero',
      outfitId: 'outfit_male_1',
      outfitName: 'Traditional Kurta',
      headgearId: 'cap_village_hat',
      headgearName: 'Village Hat',
      ageScale: 1.0,
      accentColor: Color(0xFFE040FB),
      suggestedTemplateTitle: 'Village Morning',
    ),
    LockerPresetCombo(
      id: 'preset_cyber_detective',
      title: 'Cyber Detective',
      subtitle: 'Coat Suit • Neon Visor • Dolly Push',
      baseGroup: CharacterBaseGroup.men,
      eraStyle: CharacterEraStyle.cyber,
      role: 'Cyber Serious Detective',
      outfitId: 'outfit_male_0',
      outfitName: 'Coat Suit',
      headgearId: 'cap_neon_visor',
      headgearName: 'Neon Visor',
      ageScale: 1.0,
      accentColor: Color(0xFF00E5FF),
      suggestedTemplateTitle: 'Rainy Street',
    ),
    LockerPresetCombo(
      id: 'preset_royal_queen',
      title: 'Royal Queen',
      subtitle: 'Saree • Crown • Slow Zoom-In',
      baseGroup: CharacterBaseGroup.women,
      eraStyle: CharacterEraStyle.fantasy,
      role: 'Royal Determined Queen',
      outfitId: 'outfit_female_0',
      outfitName: 'Traditional Saree',
      headgearId: 'cap_crown',
      headgearName: 'Crown',
      ageScale: 1.0,
      accentColor: Color(0xFFFFB300),
      suggestedTemplateTitle: 'Hall Scene #1',
    ),
    LockerPresetCombo(
      id: 'preset_kid_scout',
      title: 'Kid Forest Scout',
      subtitle: 'School Uniform • Hero Cap • 65% Fit',
      baseGroup: CharacterBaseGroup.kidsBoys,
      eraStyle: CharacterEraStyle.modern,
      role: 'Forest Curious Scout',
      outfitId: 'outfit_kid_0',
      outfitName: 'School Uniform',
      headgearId: 'cap_hero',
      headgearName: 'Hero Cap',
      ageScale: 0.65,
      accentColor: Color(0xFF4CAF50),
      suggestedTemplateTitle: 'Forest Mist',
    ),
    LockerPresetCombo(
      id: 'preset_sheru_lion',
      title: 'Sheru Forest Guard',
      subtitle: 'Ranger Gear • Tracking Shot',
      baseGroup: CharacterBaseGroup.animals,
      eraStyle: CharacterEraStyle.fantasy,
      role: 'Forest Brave Sheru Lion',
      outfitId: 'outfit_male_4',
      outfitName: 'Forest Ranger',
      headgearId: 'cap_none',
      headgearName: 'No Cap',
      ageScale: 1.0,
      accentColor: Color(0xFFFF7043),
      suggestedTemplateTitle: 'Forest Mist',
    ),
    LockerPresetCombo(
      id: 'preset_mango_guide',
      title: 'Mango Story Guide',
      subtitle: 'Festive • Orbit Pan',
      baseGroup: CharacterBaseGroup.fruits,
      eraStyle: CharacterEraStyle.traditional,
      role: 'Village Jolly Mango Boy',
      outfitId: 'outfit_male_2',
      outfitName: 'Sherwani Set',
      headgearId: 'cap_turban',
      headgearName: 'Turban',
      ageScale: 0.85,
      accentColor: Color(0xFFFFCA28),
      suggestedTemplateTitle: 'Tour Scene #1',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070812),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B16),
        title: const Text('Locker Presets'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: defaultPresets.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final preset = defaultPresets[index];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: const Color(0xFF101322),
              border: Border.all(color: preset.accentColor.withOpacity(0.55)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: preset.accentColor.withOpacity(0.18),
                  child: Icon(Icons.auto_awesome, color: preset.accentColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        preset.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        preset.role,
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Text(
                        '${preset.subtitle} • ${(preset.ageScale * 100).round()}%',
                        style: const TextStyle(color: Colors.white54, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    onApplyPreset(preset);
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: preset.accentColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  child: const Text('Use', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
