enum CharacterEraStyle {
  traditional,
  modern,
  fantasy,
  cyber,
  vintage,
}

class CastMember {
  final int slotNumber;
  final String customName;
  final String base;
  final String sub;
  final String role;
  final String era;
  final String emotion;
  final String ageScale;
  final String buildPreset;
  final String heightPreset;
  final String skinToneKey;
  final int outfitIndex;

  const CastMember({
    required this.slotNumber,
    required this.customName,
    this.base = 'Men',
    this.sub = 'Male Adult',
    this.role = 'Hero',
    this.era = 'Traditional',
    this.emotion = 'Brave',
    this.ageScale = 'Adult (100% Fit)',
    this.buildPreset = 'Fit',
    this.heightPreset = 'Medium',
    this.skinToneKey = 'brown',
    this.outfitIndex = 0,
  });

  CastMember copyWith({
    int? slotNumber,
    String? customName,
    String? base,
    String? sub,
    String? role,
    String? era,
    String? emotion,
    String? ageScale,
    String? buildPreset,
    String? heightPreset,
    String? skinToneKey,
    int? outfitIndex,
  }) {
    return CastMember(
      slotNumber: slotNumber ?? this.slotNumber,
      customName: customName ?? this.customName,
      base: base ?? this.base,
      sub: sub ?? this.sub,
      role: role ?? this.role,
      era: era ?? this.era,
      emotion: emotion ?? this.emotion,
      ageScale: ageScale ?? this.ageScale,
      buildPreset: buildPreset ?? this.buildPreset,
      heightPreset: heightPreset ?? this.heightPreset,
      skinToneKey: skinToneKey ?? this.skinToneKey,
      outfitIndex: outfitIndex ?? this.outfitIndex,
    );
  }
}

class CharacterLockerState {
  final int sceneNumber;
  final List cast;

  const CharacterLockerState({
    required this.sceneNumber,
    this.cast = const [],
  });
}
