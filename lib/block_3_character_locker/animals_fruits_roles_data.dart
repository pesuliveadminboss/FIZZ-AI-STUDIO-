import 'character_models.dart';

/// Generates Animals & Fruits character roles dynamically using
/// Era/Style x Mood/Acting x Base Archetype combinations.
class AnimalsFruitsRolesData {
  static const List<String> animalBases = [
    'Sheru Lion',
    'Forest Monkey',
    'Temple Bull',
    'Guard Dog',
    'Bengal Tiger',
    'Royal Elephant',
    'Smart Cat',
    'Clever Fox',
    'Wolf Scout',
    'Bear Elder',
    'Peacock Dancer',
    'Owl Scholar',
    'Deer Runner',
    'Eagle Sentinel',
  ];

  static const List<String> fruitBases = [
    'Mango Boy',
    'Apple Knight',
    'Banana Runner',
    'Jackfruit Elder',
    'Coconut Monk',
    'Watermelon Guard',
    'Grapes Wizard',
    'Papaya Guide',
    'Orange Merchant',
    'Pineapple Chef',
    'Strawberry Princess',
    'Lemon Detective',
    'Guava Warrior',
    'Pomegranate King',
  ];

  static const List<String> eraStyles = [
    'Village',
    'Modern',
    'Royal',
    'Cyber',
    'Forest',
    'Mythic',
  ];

  static const List<String> moods = [
    'Brave',
    'Smiling',
    'Serious',
    'Curious',
    'Jolly',
    'Determined',
  ];

  /// Returns generated Animal roles (14 x 6 x 6 = 504 unique roles).
  static List<String> getAnimalRoles() {
    final List<String> roles = [];
    for (final era in eraStyles) {
      for (final base in animalBases) {
        for (final mood in moods) {
          roles.add('$era $mood $base');
        }
      }
    }
    return roles;
  }

  /// Returns generated Fruit roles (14 x 6 x 6 = 504 unique roles).
  static List<String> getFruitRoles() {
    final List<String> roles = [];
    for (final era in eraStyles) {
      for (final base in fruitBases) {
        for (final mood in moods) {
          roles.add('$era $mood $base');
        }
      }
    }
    return roles;
  }

  /// Combined list of Animal and Fruit roles.
  static List<String> getAllRoles() => [
        ...getAnimalRoles(),
        ...getFruitRoles(),
      ];

  /// Filter Animal & Fruit roles by keyword and optional sub-group.
  static List<String> search(
    String query, {
    CharacterBaseGroup? filterGroup,
    int limit = 60,
  }) {
    final q = query.trim().toLowerCase();
    final List<String> pool;
    if (filterGroup == CharacterBaseGroup.fruits) {
      pool = getFruitRoles();
    } else if (filterGroup == CharacterBaseGroup.animals) {
      pool = getAnimalRoles();
    } else {
      pool = getAllRoles();
    }

    if (q.isEmpty) {
      return pool.take(limit).toList();
    }
    return pool
        .where((role) => role.toLowerCase().contains(q))
        .take(limit)
        .toList();
  }

  /// Detects whether a role belongs to fruits or animals.
  static CharacterBaseGroup detectSubGroup(String roleName) {
    final lower = roleName.toLowerCase();
    for (final fruit in fruitBases) {
      if (lower.contains(fruit.toLowerCase())) {
        return CharacterBaseGroup.fruits;
      }
    }
    return CharacterBaseGroup.animals;
  }
}
