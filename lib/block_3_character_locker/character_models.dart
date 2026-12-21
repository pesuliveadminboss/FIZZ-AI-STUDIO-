import 'package:flutter/material.dart';

/// Base character group used for roles, physique defaults, and outfit auto-fit.
enum CharacterBaseGroup {
  men,
  women,
  kidsBoys,
  kidsGirls,
  animals,
  fruits,
}

/// Visual era or universe style for dynamic role/variant generation.
enum CharacterEraStyle {
  traditional,
  modern,
  fantasy,
  cyber,
  vintage,
  retro,
}

/// Body width / build presets for the full-body viewer.
enum BodyBuild {
  lean,
  fit,
  stout,
  muscular,
}

/// Height presets for the full-body viewer.
enum BodyHeight {
  short,
  medium,
  tall,
}

/// Acting / mood preset attached to a character in a scene.
enum ActingEmotion {
  brave,
  smiling,
  angry,
  crying,
  thinking,
  shocked,
  laughing,
  determined,
}

/// Outfit target category for smart auto-fit scaling.
enum OutfitCategory {
  male,
  female,
  kids,
  unisex,
}

/// Camera motion types for 3–6 second animated scene templates.
enum CameraMotion {
  panRight,
  panLeft,
  slowZoomIn,
  dollyPush,
  orbitPan,
  trackingShot,
}

class OutfitItem {
  final String id;
  final String name;
  final OutfitCategory category;
  final String subtitle;
  final IconData icon;
  final Color primaryColor;
  final bool supportsKidScale;

  const OutfitItem({
    required this.id,
    required this.name,
    required this.category,
    required this.subtitle,
    required this.icon,
    required this.primaryColor,
    this.supportsKidScale = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category.name,
        'subtitle': subtitle,
        'primaryColor': primaryColor.value,
        'supportsKidScale': supportsKidScale,
      };
}

class HeadgearItem {
  final String id;
  final String name;
  final IconData icon;
  final Color accentColor;

  const HeadgearItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.accentColor,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'accentColor': accentColor.value,
      };
}

class SceneTemplateItem {
  final String id;
  final String title;
  final String category;
  final String weather;
  final int durationSeconds;
  final CameraMotion motion;
  final Color startColor;
  final Color endColor;
  final IconData icon;

  const SceneTemplateItem({
    required this.id,
    required this.title,
    required this.category,
    required this.weather,
    required this.durationSeconds,
    required this.motion,
    required this.startColor,
    required this.endColor,
    required this.icon,
  });

  String get motionLabel {
    switch (motion) {
      case CameraMotion.panRight:
        return 'Pan Right';
      case CameraMotion.panLeft:
        return 'Pan Left';
      case CameraMotion.slowZoomIn:
        return 'Slow Zoom-In';
      case CameraMotion.dollyPush:
        return 'Dolly Push';
      case CameraMotion.orbitPan:
        return 'Orbit Pan';
      case CameraMotion.trackingShot:
        return 'Tracking Shot';
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'weather': weather,
        'durationSeconds': durationSeconds,
        'motion': motion.name,
      };
}

class CharacterVariant {
  final String id;
  final String displayName;
  final CharacterBaseGroup baseGroup;
  final CharacterEraStyle eraStyle;
  final String role;
  final ActingEmotion emotion;
  final BodyBuild build;
  final BodyHeight height;
  final double ageScale;
  final String outfitId;
  final String outfitName;
  final String headgearId;
  final String headgearName;
  final Color accentColor;

  const CharacterVariant({
    required this.id,
    required this.displayName,
    required this.baseGroup,
    required this.eraStyle,
    required this.role,
    required this.emotion,
    required this.build,
    required this.height,
    required this.ageScale,
    required this.outfitId,
    required this.outfitName,
    required this.headgearId,
    required this.headgearName,
    required this.accentColor,
  });

  CharacterVariant copyWith({
    String? id,
    String? displayName,
    CharacterBaseGroup? baseGroup,
    CharacterEraStyle? eraStyle,
    String? role,
    ActingEmotion? emotion,
    BodyBuild? build,
    BodyHeight? height,
    double? ageScale,
    String? outfitId,
    String? outfitName,
    String? headgearId,
    String? headgearName,
    Color? accentColor,
  }) {
    return CharacterVariant(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      baseGroup: baseGroup ?? this.baseGroup,
      eraStyle: eraStyle ?? this.eraStyle,
      role: role ?? this.role,
      emotion: emotion ?? this.emotion,
      build: build ?? this.build,
      height: height ?? this.height,
      ageScale: ageScale ?? this.ageScale,
      outfitId: outfitId ?? this.outfitId,
      outfitName: outfitName ?? this.outfitName,
      headgearId: headgearId ?? this.headgearId,
      headgearName: headgearName ?? this.headgearName,
      accentColor: accentColor ?? this.accentColor,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'displayName': displayName,
        'baseGroup': baseGroup.name,
        'eraStyle': eraStyle.name,
        'role': role,
        'emotion': emotion.name,
        'build': build.name,
        'height': height.name,
        'ageScale': ageScale,
        'outfitId': outfitId,
        'outfitName': outfitName,
        'headgearId': headgearId,
        'headgearName': headgearName,
        'accentColor': accentColor.value,
      };
}

class SceneCastMember {
  final int slotNumber;
  final CharacterVariant character;
  final bool isLocked;

  const SceneCastMember({
    required this.slotNumber,
    required this.character,
    this.isLocked = true,
  });

  SceneCastMember copyWith({
    int? slotNumber,
    CharacterVariant? character,
    bool? isLocked,
  }) {
    return SceneCastMember(
      slotNumber: slotNumber ?? this.slotNumber,
      character: character ?? this.character,
      isLocked: isLocked ?? this.isLocked,
    );
  }

  Map<String, dynamic> toJson() => {
        'slotNumber': slotNumber,
        'isLocked': isLocked,
        'character': character.toJson(),
      };
}

class CharacterLockerState {
  final int sceneNumber;
  final List<SceneCastMember> cast;
  final SceneTemplateItem? selectedTemplate;
  final bool isSceneLocked;

  const CharacterLockerState({
    this.sceneNumber = 1,
    this.cast = const [],
    this.selectedTemplate,
    this.isSceneLocked = false,
  });

  CharacterLockerState copyWith({
    int? sceneNumber,
    List<SceneCastMember>? cast,
    SceneTemplateItem? selectedTemplate,
    bool? isSceneLocked,
  }) {
    return CharacterLockerState(
      sceneNumber: sceneNumber ?? this.sceneNumber,
      cast: cast ?? this.cast,
      selectedTemplate: selectedTemplate ?? this.selectedTemplate,
      isSceneLocked: isSceneLocked ?? this.isSceneLocked,
    );
  }

  Map<String, dynamic> toJson() => {
        'sceneNumber': sceneNumber,
        'isSceneLocked': isSceneLocked,
        'selectedTemplate': selectedTemplate?.toJson(),
        'cast': cast.map((e) => e.toJson()).toList(),
      };
}
