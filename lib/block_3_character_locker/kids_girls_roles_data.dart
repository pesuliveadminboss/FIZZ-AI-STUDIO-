import 'character_models.dart';

/// Generates 500+ unique Kids (Girls) character roles dynamically using
/// Era/Style x Mood/Acting x Base Profession combinations.
class KidsGirlsRolesData {
  static const double defaultKidScale = 0.65;

  static const List<String> baseProfessions = [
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

  static const List<String> eraStyles = [
    'Village',
    'Modern',
    'Royal',
    'Cyber',
    'Forest',
    'Vintage',
  ];

  static const List<String> moods = [
    'Brave',
    'Smiling',
    'Serious',
    'Curious',
    'Jolly',
    'Determined',
  ];

  /// Full generated list: 14 professions x 6 eras x 6 moods = 504 unique roles.
  static List<String> getAllRoles() {
    final List<String> roles = [];
    for (final era in eraStyles) {
      for (final profession in baseProfessions) {
        for (final mood in moods) {
          roles.add('$era $mood $profession');
        }
      }
    }
    return roles;
  }

  /// Filter Kids Girls roles by search keyword.
  static List<String> search(String query, {int limit = 60}) {
    final q = query.trim().toLowerCase();
    final all = getAllRoles();
    if (q.isEmpty) {
      return all.take(limit).toList();
    }
    return all
        .where((role) => role.toLowerCase().contains(q))
        .take(limit)
        .toList();
  }

  /// Quick helper to map a selected role name into a CharacterEraStyle enum.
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
