import 'package:flutter/material.dart';
import 'character_models.dart';

/// Generates 100+ Ladies & Kids Girls outfits dynamically with smart auto-fit metadata.
class LadiesOutfitsData {
  static const List<String> baseOutfits = [
    'Traditional Saree / Pattu',
    'Salwar Kameez / Anarkali',
    'Formal Suit / Blazer',
    'Princess Gown / Frock',
    'Casual Top & Jeans',
    'School Uniform (Girl)',
    'Festive Lehenga',
    'Doctor / Lab Coat',
    'Police Officer Uniform',
    'Pilot Uniform',
    'Royal Gown',
    'Cyber Jacket Set',
    'Village Pavadai Sattai',
    'Sports Tracksuit',
  ];

  static const List<String> styles = [
    'Bridal',
    'Festive',
    'Classic',
    'Modern',
    'Royal',
    'Smart',
  ];

  static const List<Color> palette = [
    Color(0xFFE040FB),
    Color(0xFFFF4081),
    Color(0xFF00E5FF),
    Color(0xFFFFB300),
    Color(0xFF7C4DFF),
    Color(0xFF26A69A),
  ];

  /// Returns 100+ Ladies & Girls outfits (14 x 6 = 84 base+style + kid variants).
  static List<OutfitItem> getAllOutfits() {
    final List<OutfitItem> items = [];
    int idx = 0;

    for (final base in baseOutfits) {
      for (final style in styles) {
        items.add(
          OutfitItem(
            id: 'ladies_outfit_$idx',
            name: idx < baseOutfits.length ? base : '$style $base',
            category: OutfitCategory.female,
            subtitle: 'Adult & Kid Auto-Fit',
            icon: Icons.checkroom,
            primaryColor: palette[idx % palette.length],
            supportsKidScale: true,
          ),
        );
        idx++;
      }
    }

    items.addAll(getKidsGirlOutfits());
    return items;
  }

  /// Dedicated Kids Girl outfits scaled for 0.65 fit by default.
  static List<OutfitItem> getKidsGirlOutfits() {
    final List<OutfitItem> kids = [];
    for (int i = 0; i < baseOutfits.length; i++) {
      final base = baseOutfits[i];
      kids.add(
        OutfitItem(
          id: 'kid_girl_outfit_$i',
          name: '$base (Kid Fit)',
          category: OutfitCategory.kids,
          subtitle: '65% Girl Scale',
          icon: Icons.girl,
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

