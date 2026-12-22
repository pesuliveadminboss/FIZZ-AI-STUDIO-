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

  static const List skinTones = [
    {'key': 'white', 'label': 'White', 'color': Color(0xFFFDE2C8)},
    {'key': 'brown', 'label': 'Brown', 'color': Color(0xFFD89B6C)},
    {'key': 'dark', 'label': 'Dark', 'color': Color(0xFF8D5524)},
    {'key': 'black', 'label': 'Black', 'color': Color(0xFF4A2E1B)},
  ];

  static const List roleCatalog = [
    'Hero', 'Heroine', 'Villager', 'Businessman', 'Detective', 'Police',
    'Doctor', 'Farmer', 'Explorer', 'Princess', 'Guardian', 'Scientist',
    'Architect', 'Chef', 'Pilot', 'Lawyer', 'Judge', 'Journalist', 'Teacher',
    'Professor', 'Soldier', 'Captain', 'Commander', 'General', 'King', 'Queen',
    'Prince', 'Knight', 'Samurai', 'Ninja', 'Pirate', 'Viking', 'Wizard',
    'Witch', 'Sorcerer', 'Monk', 'Priest', 'Warrior', 'Archer', 'Assassin',
    'Bodyguard', 'Spy', 'Agent', 'Hacker', 'Engineer', 'Mechanic', 'Driver',
    'Racer', 'Astronaut', 'Commander AI', 'Cyborg', 'Android', 'Artist',
    'Painter', 'Sculptor', 'Musician', 'Singer', 'Dancer', 'Actor', 'Director',
    'Producer', 'Photographer', 'Writer', 'Poet', 'Merchant', 'Shopkeeper',
    'Tailor', 'Blacksmith', 'Carpenter', 'Potter', 'Fisher', 'Hunter',
    'Ranger', 'Forester', 'Botanist', 'Archaeologist', 'Historian', 'Mayor',
    'Governor', 'Minister', 'Diplomat', 'Ambassador', 'Banker', 'Investor',
    'CEO', 'Founder', 'Coach', 'Athlete', 'Boxer', 'Wrestler', 'Swimmer',
    'Runner', 'Cyclist', 'Mountaineer', 'Sailor', 'Captain Ship', 'Firefighter',
    'Paramedic', 'Nurse', 'Surgeon', 'Pharmacist', 'Vet', 'Chef Pastry',
    'Barista', 'Waiter', 'Host', 'Traveler', 'Nomad', 'Guide', 'Sheriff',
    'Marshal',
  ];

  static const List maleOutfits = [
    {
      'title': 'Coat Suit / Blazer',
      'fit': 'Fits Man & Boy',
      'style': 'suit',
      'color': Color(0xFF283593),
      'accent': Color(0xFF90CAF9),
    },
    {
      'title': 'Traditional Kurta',
      'fit': 'Fits Man & Boy',
      'style': 'kurta',
      'color': Color(0xFFF5E6C8),
      'accent': Color(0xFFD4AF37),
    },
    {
      'title': 'Sherwani / Festive',
      'fit': 'Fits Man & Boy',
      'style': 'sherwani',
      'color': Color(0xFF8E24AA),
      'accent': Color(0xFFFFD54F),
    },
    {
      'title': 'Casual Denim Jacket',
      'fit': 'Fits Man & Boy',
      'style': 'jacket',
      'color': Color(0xFF1E88E5),
      'accent': Color(0xFF80DEEA),
    },
    {
      'title': 'Forest Ranger / Khaki',
      'fit': 'Fits Man & Boy',
      'style': 'jacket',
      'color': Color(0xFF795548),
      'accent': Color(0xFFA5D6A7),
    },
    {
      'title': 'Police Uniform',
      'fit': 'Fits Man & Boy',
      'style': 'suit',
      'color': Color(0xFF37474F),
      'accent': Color(0xFFFFC107),
    },
    {
      'title': 'Sports / Hoodie Set',
      'fit': 'Fits Man & Boy',
      'style': 'jacket',
      'color': Color(0xFF00838F),
      'accent': Color(0xFF84FFFF),
    },
  ];

  static const List femaleOutfits = [
    {
      'title': 'Royal Silk Saree',
      'fit': 'Fits Woman & Girl',
      'style': 'saree',
      'color': Color(0xFFC2185B),
      'accent': Color(0xFFFFD54F),
    },
    {
      'title': 'Anarkali Festive',
      'fit': 'Fits Woman & Girl',
      'style': 'kurta',
      'color': Color(0xFF7B1FA2),
      'accent': Color(0xFFF48FB1),
    },
    {
      'title': 'Modern Blazer Set',
      'fit': 'Fits Woman & Girl',
      'style': 'suit',
      'color': Color(0xFF3949AB),
      'accent': Color(0xFF80DEEA),
    },
    {
      'title': 'Forest Explorer Tunic',
      'fit': 'Fits Woman & Girl',
      'style': 'jacket',
      'color': Color(0xFF2E7D32),
      'accent': Color(0xFFC5E1A5),
    },
  ];

  static const List kidsOutfits = [
    {
      'title': 'Scout Uniform',
      'fit': 'Fits Kid Scale',
      'style': 'jacket',
      'color': Color(0xFF6D4C41),
      'accent': Color(0xFFFFE082),
    },
    {
      'title': 'Fairy / Royal Gown',
      'fit': 'Fits Kid Scale',
      'style': 'saree',
      'color': Color(0xFFEC407A),
      'accent': Color(0xFFFFF59D),
    },
    {
      'title': 'Hoodie & Jeans',
      'fit': 'Fits Kid Scale',
      'style': 'jacket',
      'color': Color(0xFF00ACC1),
      'accent': Color(0xFF4DD0E1),
    },
  ];

  static List outfitsForTab(String tab) {
    if (tab == 'FEMALE OUTFITS') return List.from(femaleOutfits);
    if (tab == 'KIDS OUTFITS') return List.from(kidsOutfits);
    return List.from(maleOutfits);
  }

  static const List outfits = maleOutfits;

  static final List templates = [
    {
      'title': 'Village Morning',
      'meta': '6s • Pan Right',
      'sceneType': 'village',
      'start': const Color(0xFFFF8F00),
      'end': const Color(0xFF1B5E20),
    },
    {
      'title': 'Forest Mist',
      'meta': '6s • Slow Zoom',
      'sceneType': 'forest',
      'start': const Color(0xFF2E7D32),
      'end': const Color(0xFF0A1F18),
    },
    {
      'title': 'Rainy Street',
      'meta': '6s • Dolly Push',
      'sceneType': 'rain',
      'start': const Color(0xFF1A237E),
      'end': const Color(0xFF090D24),
    },
    {
      'title': 'Desert Dunes',
      'meta': '6s • Orbit Pan',
      'sceneType': 'desert',
      'start': const Color(0xFFE65100),
      'end': const Color(0xFF4E342E),
    },
    {
      'title': 'Royal Hall',
      'meta': '6s • Crane Up',
      'sceneType': 'royal',
      'start': const Color(0xFF6A1B9A),
      'end': const Color(0xFF1A0D2E),
    },
    {
      'title': 'Space Station',
      'meta': '6s • Tilt Arc',
      'sceneType': 'space',
      'start': const Color(0xFF00838F),
      'end': const Color(0xFF050B18),
    },
  ];

  static Color skinColorForKey(String key) {
    for (final item in skinTones) {
      final map = item as Map;
      if (map['key'] == key) {
        return (map['color'] as Color?) ?? const Color(0xFFD89B6C);
      }
    }
    return const Color(0xFFD89B6C);
  }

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
