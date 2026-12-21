import 'package:flutter/material.dart';
import 'character_models.dart';

/// Headgear / cap presets and picker screen for Block 3 Character Locker.
class CapsHeadgearData {
  static const List<HeadgearItem> items = [
    HeadgearItem(
      id: 'cap_none',
      name: 'No Cap',
      icon: Icons.block,
      accentColor: Color(0xFF90A4AE),
    ),
    HeadgearItem(
      id: 'cap_hero',
      name: 'Hero Cap',
      icon: Icons.sports_baseball,
      accentColor: Color(0xFFE040FB),
    ),
    HeadgearItem(
      id: 'cap_village_hat',
      name: 'Village Hat',
      icon: Icons.agriculture,
      accentColor: Color(0xFFFFB300),
    ),
    HeadgearItem(
      id: 'cap_neon_visor',
      name: 'Neon Visor',
      icon: Icons.visibility,
      accentColor: Color(0xFF00E5FF),
    ),
    HeadgearItem(
      id: 'cap_crown',
      name: 'Royal Crown',
      icon: Icons.workspace_premium,
      accentColor: Color(0xFFFFD54F),
    ),
    HeadgearItem(
      id: 'cap_turban',
      name: 'Turban',
      icon: Icons.face_retouching_natural,
      accentColor: Color(0xFFFF7043),
    ),
    HeadgearItem(
      id: 'cap_helmet',
      name: 'Tactical Helmet',
      icon: Icons.security,
      accentColor: Color(0xFF4CAF50),
    ),
    HeadgearItem(
      id: 'cap_safari_hat',
      name: 'Safari Hat',
      icon: Icons.explore,
      accentColor: Color(0xFF26A69A),
    ),
  ];

  static HeadgearItem findById(String? id) {
    return items.firstWhere(
      (item) => item.id == id,
      orElse: () => items.first,
    );
  }
}

class CapsHeadgearScreen extends StatelessWidget {
  final String? selectedId;
  final ValueChanged<HeadgearItem> onSelected;

  const CapsHeadgearScreen({
    super.key,
    required this.onSelected,
    this.selectedId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070812),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B16),
        title: const Text('Caps & Headgear'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.4,
        ),
        itemCount: CapsHeadgearData.items.length,
        itemBuilder: (context, index) {
          final item = CapsHeadgearData.items[index];
          final isSelected = item.id == selectedId;
          return InkWell(
            onTap: () {
              onSelected(item);
              Navigator.of(context).pop();
            },
            borderRadius: BorderRadius.circular(13),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                color: isSelected
                    ? const Color(0xFF221438)
                    : const Color(0xFF101322),
                border: Border.all(
                  color: isSelected ? item.accentColor : Colors.white12,
                  width: isSelected ? 1.8 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(item.icon, color: item.accentColor, size: 24),
                  const Spacer(),
                  Text(
                    item.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13.5,
                    ),
                  ),
                  Text(
                    isSelected ? 'Selected' : 'Tap to apply',
                    style: const TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
