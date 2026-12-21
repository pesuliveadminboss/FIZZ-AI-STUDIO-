import 'package:flutter/material.dart';

class CharacterLockerCatalog {
  static const List quickPresets = [
    'Aarav',
    'Meera',
    'Kavin',
    'Diya',
    'Sheru Lion',
    'Businessman',
    'Detective',
    'Police',
  ];

  static const List roleCatalog = [
    'Hero',
    'Heroine',
    'Villager',
    'Businessman',
    'Detective',
    'Police',
    'Doctor',
    'Farmer',
    'Explorer',
    'Princess',
    'Guardian',
    'Scientist',
    'Architect',
    'Chef',
    'Pilot',
  ];

  static const List outfits = [
    {'title': 'Coat Suit / Blazer', 'fit': 'Fits Man & Boy'},
    {'title': 'Traditional Kurta', 'fit': 'Fits Man & Boy'},
    {'title': 'Sherwani / Festive', 'fit': 'Fits Man & Boy'},
    {'title': 'Casual Denim Jacket', 'fit': 'Fits Man & Boy'},
    {'title': 'Forest Ranger / Khaki', 'fit': 'Fits Man & Boy'},
    {'title': 'Police Uniform', 'fit': 'Fits Man & Boy'},
    {'title': 'Sports / Hoodie Set', 'fit': 'Fits Man & Boy'},
  ];

  static final List templates = [
    {
      'title': 'Village Morning',
      'meta': '6s • Pan Right',
      'start': const Color(0xFF3E2723),
      'end': const Color(0xFF1B5E20),
    },
    {
      'title': 'Forest Mist',
      'meta': '6s • Slow Zoom',
      'start': const Color(0xFF1B3B2B),
      'end': const Color(0xFF0D231B),
    },
    {
      'title': 'Rainy Street',
      'meta': '6s • Dolly Push',
      'start': const Color(0xFF1A237E),
      'end': const Color(0xFF0D1333),
    },
    {
      'title': 'Desert Dunes',
      'meta': '6s • Orbit Pan',
      'start': const Color(0xFF6D4C41),
      'end': const Color(0xFF3E2723),
    },
    {
      'title': 'Royal Hall',
      'meta': '6s • Crane Up',
      'start': const Color(0xFF4A148C),
      'end': const Color(0xFF1A0D2E),
    },
    {
      'title': 'Space Station',
      'meta': '6s • Tilt Arc',
      'start': const Color(0xFF006064),
      'end': const Color(0xFF091628),
    },
  ];

  static List filterPresets(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return List.from(quickPresets);
    final out = [];
    for (final item in quickPresets) {
      final text = item.toString();
      if (text.toLowerCase().contains(q)) {
        out.add(text);
      }
    }
    return out;
  }

  static List filterRoles(String query, String fallbackRole) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return List.from(roleCatalog);
    final out = [];
    for (final item in roleCatalog) {
      final text = item.toString();
      if (text.toLowerCase().contains(q)) {
        out.add(text);
      }
    }
    return out.isEmpty ? [fallbackRole] : out;
  }

  static String detectRoleFromPreset(String preset, String fallbackRole) {
    final lower = preset.toLowerCase();
    for (final role in roleCatalog) {
      final r = role.toString();
      if (lower.contains(r.toLowerCase())) {
        return r;
      }
    }
    return fallbackRole;
  }
}
