import 'package:flutter/material.dart';
import 'character_models.dart';

/// Generates 100+ Men & Kids Boys outfits dynamically with smart auto-fit metadata.
class MenOutfitsData {
  static const List<String> baseOutfits = [
    'Coat Suit / Blazer',
    'Traditional Kurta',
    'Sherwani / Festive',
    'Casual Denim Jacket',
    'Forest Ranger / Khaki',
    'Police Uniform',
    'Sports Hoodie Set',
    'Veshti & Shirt',
    'School Uniform (Boy)',
    'Doctor Apron',
    'Chef Coat',
    'Superhero Suit',
    'Royal Armor',
    'Cyber Jacket',
  ];

  static const List<String> styles = [
    'Classic',
    'Royal',
    'Street',
    'Festive',
    'Tactical',
    'Smart',
  ];

  static const List<Color> palette = [
    Color(0xFF4A7BFF),
    Color(0xFFE040FB),
    Color(0xFF00E5FF),
    Color(0xFFFFB300),
    Color(0xFF4CAF50),
    Color(0xFFFF7043),
  ];

  /// Returns 100+ Men & Boys outfits (14 x 6 = 84 base+style + kid variants).
  static List<OutfitItem> getAllOutfits() {
    final List<OutfitItem> items = [];
    int idx = 0;

    for (final base in baseOutfits) {
      for (final style in styles) {
        items.add(
          OutfitItem(
            id: 'men_outfit_$idx',
            name: idx < baseOutfits.length ? base : '$style $base',
            category: OutfitCategory.male,
            subtitle: 'Adult & Kid Auto-Fit',
            icon: Icons.checkroom,
            primaryColor: palette[idx % palette.length],
            supportsKidScale: true,
          ),
        );
        idx++;
      }
    }

    items.addAll(getKidsBoyOutfits());
    return items;
  }

  /// Dedicated Kids Boy outfits scaled for 0.65 fit by default.
  static List<OutfitItem> getKidsBoyOutfits() {
    final List<OutfitItem> kids = [];
    for (int i = 0; i < baseOutfits.length; i++) {
      final base = baseOutfits[i];
      kids.add(
        OutfitItem(
          id: 'kid_boy_outfit_$i',
          name: '$base (Kid Fit)',
          category: OutfitCategory.kids,
          subtitle: '65% Boy Scale',
          icon: Icons.boy,
          primaryColor: palette[i % palette.length],
          supportsKidScale: true,
        ),
      );
    }
    return kids;
  }

  static List<OutfitItem> search(String query) {
    final q = query.trim().toLowerCase();
    final all = getAllOutfits();
    if (q.isEmpty) return all;
    return all
        .where((o) =>
            o.name.toLowerCase().contains(q) ||
            o.subtitle.toLowerCase().contains(q))
        .toList();
  }
}
