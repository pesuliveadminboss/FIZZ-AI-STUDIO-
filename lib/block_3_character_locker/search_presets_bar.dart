import 'package:flutter/material.dart';

/// Search bar and quick preset chips for roles, names, outfits, and templates.
class SearchPresetsBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onPresetSelected;
  final String? activePreset;
  final List<String> presets;

  const SearchPresetsBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onPresetSelected,
    this.activePreset,
    this.presets = const [
      'Aarav',
      'Meera',
      'Kavin',
      'Diya',
      'Sheru Lion',
      'Mango Boy',
      'Businessman',
      'Detective',
      'Coat Suit',
      'Rainy Street',
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          onChanged: onChanged,
          style: const TextStyle(color: Colors.white, fontSize: 13.5),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search, color: Color(0xFF00E5FF)),
            suffixIcon: controller.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.clear, color: Colors.white54, size: 18),
                    onPressed: () {
                      controller.clear();
                      onChanged('');
                    },
                  ),
            hintText: 'Search 500+ Roles, Names, Outfits & 1,000+ Scenes...',
            hintStyle: const TextStyle(color: Colors.white38, fontSize: 12.5),
            filled: true,
            fillColor: const Color(0xFF101322),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: const BorderSide(color: Colors.white12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: const BorderSide(color: Color(0xFFE040FB), width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 34,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: presets.length,
            separatorBuilder: (_, __) => const SizedBox(width: 6),
            itemBuilder: (context, index) {
              final tag = presets[index];
              final selected = activePreset == tag || controller.text.trim() == tag;
              return ChoiceChip(
                label: Text(
                  tag,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: selected ? Colors.white : Colors.white70,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                selected: selected,
                onSelected: (_) {
                  controller.text = tag;
                  onChanged(tag);
                  onPresetSelected(tag);
                },
                selectedColor: const Color(0xFF8E24AA),
                backgroundColor: const Color(0xFF111424),
                side: BorderSide(
                  color: selected ? const Color(0xFFE040FB) : Colors.white12,
                ),
                visualDensity: VisualDensity.compact,
              );
            },
          ),
        ),
      ],
    );
  }
}

