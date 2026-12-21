import 'character_models.dart';

class KidsGirlsRolesData {
  static const double defaultKidScale = 0.65;

  static const List baseProfessions = [
    'Princess',
    'Scientist Kid',
    'Dancer',
    'Explorer Kid',
    'Gymnast',
    'Botanist',
    'Little Girl',
    'Storyteller',
    'Junior Detective',
    'Painter',
    'Astronaut Kid',
    'Musician',
    'Archer',
    'Doctor Kid',
  ];

  static const List eraStyles = [
    'Village',
    'Modern',
    'Royal',
    'Cyber',
    'Forest',
    'Vintage',
  ];

  static const List moods = [
    'Brave',
    'Smiling',
    'Serious',
    'Curious',
    'Jolly',
    'Determined',
  ];

  static List getAllRoles() {
    final roles = [];
    for (final era in eraStyles) {
      for (final profession in baseProfessions) {
        for (final mood in moods) {
          roles.add('$era $mood $profession');
        }
      }
    }
    return roles;
  }

  static List search(String query, {int limit = 60}) {
    final q = query.trim().toLowerCase();
    final all = getAllRoles();
    if (q.isEmpty) {
      return all.take(limit).toList();
    }
    final filtered = [];
    for (final role in all) {
      final text = role.toString();
      if (text.toLowerCase().contains(q)) {
        filtered.add(text);
        if (filtered.length >= limit) break;
      }
    }
    return filtered;
  }

  static CharacterEraStyle detectEraStyle(String roleName) {
    final lower = roleName.toLowerCase();
    if (lower.contains('cyber')) return CharacterEraStyle.cyber;
    if (lower.contains('modern')) return CharacterEraStyle.modern;
    if (lower.contains('royal') || lower.contains('forest')) {
      return CharacterEraStyle.fantasy;
    }
    if (lower.contains('vintage')) return CharacterEraStyle.vintage;
    return CharacterEraStyle.traditional;
  }
}
