import 'package:flutter/material.dart';
import 'character_models.dart';

/// Lightweight runtime generator so Block 3 keeps builds fast without
/// hardcoding thousands of lines of static lists.
class Block3DynamicGenerator {
  static const List<String> _maleBases = [
    'Hero',
    'Businessman',
    'Detective',
    'Police Officer',
    'Doctor',
    'Farmer',
    'Village Elder',
    'Chef',
    'Ranger',
    'Warrior',
  ];

  static const List<String> _femaleBases = [
    'Heroine',
    'Teacher',
    'Doctor',
    'Journalist',
    'Queen',
    'Pilot',
    'Village Woman',
    'Grandmother',
    'Scientist',
    'Explorer',
  ];

  static const List<String> _kidBoyBases = [
    'School Boy',
    'Scout',
    'Prince',
    'Gamer',
    'Painter',
    'Archer',
    'Village Boy',
    'Runner',
  ];

  static const List<String> _kidGirlBases = [
    'Princess',
    'Scientist Kid',
    'Dancer',
    'Explorer Kid',
    'Gymnast',
    'Botanist',
    'Little Girl',
    'Storyteller',
  ];

  static const List<String> _animalBases = [
    'Sheru Lion',
    'Forest Monkey',
    'Temple Bull',
    'Guard Dog',
    'Bengal Tiger',
    'Royal Elephant',
    'Smart Cat',
    'Clever Fox',
  ];

  static const List<String> _fruitBases = [
    'Mango Boy',
    'Apple Knight',
    'Banana Runner',
    'Jackfruit Elder',
    'Coconut Monk',
    'Watermelon Guard',
    'Grapes Wizard',
    'Papaya Guide',
  ];

  static const List<String> _eras = [
    'Village',
    'Modern',
    'Royal',
    'Cyber',
    'Forest',
    'Mythic',
  ];

  static const List<String> _moods = [
    'Brave',
    'Smiling',
    'Serious',
    'Curious',
    'Jolly',
    'Determined',
  ];

  static List<String> generateRolesForGroup(CharacterBaseGroup group) {
    final List<String> bases;
    switch (group) {
      case CharacterBaseGroup.men:
        bases = _maleBases;
        break;
      case CharacterBaseGroup.women:
        bases = _femaleBases;
        break;
      case CharacterBaseGroup.kidsBoys:
        bases = _kidBoyBases;
        break;
      case CharacterBaseGroup.kidsGirls:
        bases = _kidGirlBases;
        break;
      case CharacterBaseGroup.animals:
        bases = _animalBases;
        break;
      case CharacterBaseGroup.fruits:
        bases = _fruitBases;
        break;
    }

    final List<String> out = [];
    for (final era in _eras) {
      for (final role in bases) {
        for (final mood in _moods) {
          out.add('$era $mood $role');
        }
      }
    }
    return out;
  }

  static List<OutfitItem> generateOutfits(OutfitCategory category) {
    final names = category == OutfitCategory.female
        ? const [
            'Traditional Saree',
            'Salwar Kameez',
            'Formal Blazer',
            'Princess Gown',
            'Denim & Top',
            'School Uniform',
            'Festive Lehenga',
            'Lab Coat',
          ]
        : const [
            'Coat Suit',
            'Traditional Kurta',
            'Sherwani Set',
            'Denim Jacket',
            'Forest Ranger',
            'Police Uniform',
            'Sports Hoodie',
            'Veshti & Shirt',
          ];

    final isKid = category == OutfitCategory.kids;
    final palette = const [
      Color(0xFF4A7BFF),
      Color(0xFFE040FB),
      Color(0xFF00E5FF),
      Color(0xFFFFB300),
    ];

    final List<OutfitItem> list = [];
    for (int i = 0; i < names.length * 4; i++) {
      final base = names[i % names.length];
      final fitTag = isKid ? 'Kid Fit' : 'Adult & Kid Fit';
      list.add(
        OutfitItem(
          id: 'outfit_${category.name}_$i',
          name: i < names.length ? base : '$base v${(i ~/ names.length) + 1}',
          category: category,
          subtitle: fitTag,
          icon: Icons.checkroom,
          primaryColor: palette[i % palette.length],
          supportsKidScale: true,
        ),
      );
    }
    return list;
  }

  static List<SceneTemplateItem> generateTemplates() {
    const categories = [
      'Village',
      'Forest',
      'City',
      'Shop',
      'Bedroom',
      'Kitchen',
      'Hall',
      'Road',
      'Bus',
      'Cycle',
      'Desert',
      'Space',
      'Tour',
      'Rain',
      'Summer',
      'Winter',
    ];
    const motions = CameraMotion.values;
    final List<SceneTemplateItem> templates = [];

    int idx = 0;
    for (final cat in categories) {
      for (int v = 1; v <= 65; v++) {
        final motion = motions[idx % motions.length];
        templates.add(
          SceneTemplateItem(
            id: 'tpl_${cat.toLowerCase()}_$v',
            title: '$cat Scene #$v',
            category: cat,
            weather: cat == 'Rain' || cat == 'Winter' || cat == 'Summer'
                ? cat
                : 'Clear',
            durationSeconds: 6,
            motion: motion,
            startColor: const Color(0xFF1A1438),
            endColor: const Color(0xFF092A38),
            icon: Icons.movie_filter_outlined,
          ),
        );
        idx++;
      }
    }
    return templates;
  }
}

class CharacterLockerScreen extends StatefulWidget {
  final CharacterLockerState? initialState;
  final ValueChanged<CharacterLockerState>? onSceneCastLocked;

  const CharacterLockerScreen({
    super.key,
    this.initialState,
    this.onSceneCastLocked,
  });

  @override
  State<CharacterLockerScreen> createState() => _CharacterLockerScreenState();
}

class _CharacterLockerScreenState extends State<CharacterLockerScreen> {
  final TextEditingController _nameCtrl = TextEditingController(text: 'Aarav');
  final TextEditingController _searchCtrl = TextEditingController();

  CharacterBaseGroup _selectedGroup = CharacterBaseGroup.men;
  CharacterEraStyle _selectedEra = CharacterEraStyle.traditional;
  BodyBuild _selectedBuild = BodyBuild.fit;
  BodyHeight _selectedHeight = BodyHeight.medium;
  ActingEmotion _selectedEmotion = ActingEmotion.brave;
  double _ageScale = 1.0;
  String _selectedOutfit = 'Coat Suit';
  String _selectedHeadgear = 'Hero Cap';
  Color _accentColor = const Color(0xFFE040FB);

  late List<SceneCastMember> _cast;
  int _activeSlotIndex = 0;
  late final List<SceneTemplateItem> _templates;
  late SceneTemplateItem _selectedTemplate;
  bool _isSceneLocked = false;

  static const List<String> _moduleNames = [
    '1. Models',
    '2. Locker Hub',
    '3. Cast Tabs',
    '4. Search',
    '5. Presets',
    '6. Men Roles',
    '7. Women Roles',
    '8. Boys Roles',
    '9. Girls Roles',
    '10. Animals/Fruits',
    '11. Outfits Hub',
    '12. Men Dress',
    '13. Ladies Dress',
    '14. Caps',
    '15. Templates',
  ];

  @override
  void initState() {
    super.initState();
    _templates = Block3DynamicGenerator.generateTemplates();
    _selectedTemplate = _templates.first;

    final init = widget.initialState;
    if (init != null && init.cast.isNotEmpty) {
      _cast = List<SceneCastMember>.from(init.cast);
      _selectedTemplate = init.selectedTemplate ?? _templates.first;
      _isSceneLocked = init.isSceneLocked;
      _loadMemberIntoEditor(_cast.first.character);
    } else {
      _cast = [
        SceneCastMember(
          slotNumber: 1,
          character: CharacterVariant(
            id: 'cast_1',
            displayName: 'Aarav',
            baseGroup: CharacterBaseGroup.men,
            eraStyle: CharacterEraStyle.traditional,
            role: 'Village Brave Hero',
            emotion: ActingEmotion.brave,
            build: BodyBuild.fit,
            height: BodyHeight.medium,
            ageScale: 1.0,
            outfitId: 'outfit_male_0',
            outfitName: 'Coat Suit',
            headgearId: 'cap_hero',
            headgearName: 'Hero Cap',
            accentColor: const Color(0xFFE040FB),
          ),
        ),
        SceneCastMember(
          slotNumber: 2,
          character: CharacterVariant(
            id: 'cast_2',
            displayName: 'Meera',
            baseGroup: CharacterBaseGroup.women,
            eraStyle: CharacterEraStyle.traditional,
            role: 'Village Smiling Heroine',
            emotion: ActingEmotion.smiling,
            build: BodyBuild.fit,
            height: BodyHeight.medium,
            ageScale: 1.0,
            outfitId: 'outfit_female_0',
            outfitName: 'Traditional Saree',
            headgearId: 'cap_none',
            headgearName: 'No Cap',
            accentColor: const Color(0xFF00E5FF),
          ),
        ),
      ];
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _loadMemberIntoEditor(CharacterVariant char) {
    _nameCtrl.text = char.displayName;
    _selectedGroup = char.baseGroup;
    _selectedEra = char.eraStyle;
    _selectedBuild = char.build;
    _selectedHeight = char.height;
    _selectedEmotion = char.emotion;
    _ageScale = char.ageScale;
    _selectedOutfit = char.outfitName;
    _selectedHeadgear = char.headgearName;
    _accentColor = char.accentColor;
  }

  void _applyEditorToActiveSlot(String roleName) {
    if (_cast.isEmpty) return;
    final cleanName =
        _nameCtrl.text.trim().isEmpty ? 'Actor ${_activeSlotIndex + 1}' : _nameCtrl.text.trim();
    final updated = CharacterVariant(
      id: 'cast_${_activeSlotIndex + 1}',
      displayName: cleanName,
      baseGroup: _selectedGroup,
      eraStyle: _selectedEra,
      role: roleName,
      emotion: _selectedEmotion,
      build: _selectedBuild,
      height: _selectedHeight,
      ageScale: _ageScale,
      outfitId: 'outfit_${_selectedOutfit.toLowerCase().replaceAll(' ', '_')}',
      outfitName: _selectedOutfit,
      headgearId: 'cap_${_selectedHeadgear.toLowerCase().replaceAll(' ', '_')}',
      headgearName: _selectedHeadgear,
      accentColor: _accentColor,
    );
    setState(() {
      _cast[_activeSlotIndex] = _cast[_activeSlotIndex].copyWith(character: updated);
    });
  }

  void _addCharacterSlot() {
    final nextSlot = _cast.length + 1;
    final newChar = CharacterVariant(
      id: 'cast_$nextSlot',
      displayName: 'Cast $nextSlot',
      baseGroup: CharacterBaseGroup.kidsBoys,
      eraStyle: CharacterEraStyle.modern,
      role: 'Modern Brave School Boy',
      emotion: ActingEmotion.brave,
      build: BodyBuild.fit,
      height: BodyHeight.short,
      ageScale: 0.65,
      outfitId: 'outfit_kid_0',
      outfitName: 'School Uniform',
      headgearId: 'cap_none',
      headgearName: 'No Cap',
      accentColor: const Color(0xFFFFB300),
    );
    setState(() {
      _cast.add(SceneCastMember(slotNumber: nextSlot, character: newChar));
      _activeSlotIndex = _cast.length - 1;
      _loadMemberIntoEditor(newChar);
    });
  }

  void _lockSceneCast() {
    final currentRoles = Block3DynamicGenerator.generateRolesForGroup(_selectedGroup);
    final activeRole = _cast.isNotEmpty ? _cast[_activeSlotIndex].character.role : currentRoles.first;
    _applyEditorToActiveSlot(activeRole);

    final state = CharacterLockerState(
      sceneNumber: widget.initialState?.sceneNumber ?? 1,
      cast: List<SceneCastMember>.from(_cast),
      selectedTemplate: _selectedTemplate,
      isSceneLocked: true,
    );
    setState(() => _isSceneLocked = true);
    widget.onSceneCastLocked?.call(state);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Locked ${_cast.length} cast + ${_selectedTemplate.title}',
        ),
        backgroundColor: const Color(0xFF17192B),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchCtrl.text.trim().toLowerCase();
    final roles = Block3DynamicGenerator.generateRolesForGroup(_selectedGroup)
        .where((r) => query.isEmpty || r.toLowerCase().contains(query))
        .take(24)
        .toList();

    final isFemale = _selectedGroup == CharacterBaseGroup.women ||
        _selectedGroup == CharacterBaseGroup.kidsGirls;
    final outfits = Block3DynamicGenerator.generateOutfits(
      isFemale ? OutfitCategory.female : OutfitCategory.male,
    ).take(12).toList();

    final filteredTemplates = _templates
        .where((t) => query.isEmpty || t.title.toLowerCase().contains(query) || t.category.toLowerCase().contains(query))
        .take(12)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF070812),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B16),
        title: const Text('Character Locker'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFF16192C),
              border: Border.all(color: const Color(0xFFE040FB).withOpacity(0.6)),
            ),
            child: Text(
              '${_templates.length}+ Templates',
              style: const TextStyle(fontSize: 11.5, color: Color(0xFFCE93D8)),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _moduleNames.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (_, i) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: i == 1 ? const Color(0xFF2B143D) : const Color(0xFF111424),
                  border: Border.all(
                    color: i == 1 ? const Color(0xFFE040FB) : Colors.white12,
                  ),
                ),
                child: Text(
                  _moduleNames[i],
                  style: const TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'SCENE CAST SLIDER (TAP TO EDIT)',
            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Colors.white70),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 62,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _cast.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                if (index == _cast.length) {
                  return InkWell(
                    onTap: _addCharacterSlot,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: 96,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white24),
                        color: const Color(0xFF0E1120),
                      ),
                      child: const Text('+ Add Cast', style: TextStyle(color: Colors.white70)),
                    ),
                  );
                }
                final member = _cast[index];
                final active = index == _activeSlotIndex;
                return InkWell(
                  onTap: () {
                    setState(() {
                      _activeSlotIndex = index;
                      _loadMemberIntoEditor(member.character);
                    });
                  },
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: active ? const Color(0xFF211536) : const Color(0xFF101322),
                      border: Border.all(
                        color: active ? member.character.accentColor : Colors.white12,
                        width: active ? 1.6 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${member.slotNumber}. ${member.character.displayName}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12.5),
                        ),
                        Text(
                          member.character.outfitName,
                          style: const TextStyle(color: Colors.white60, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _searchCtrl,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.white54),
              hintText: 'Search roles, outfits, or 1,000+ templates...',
              hintStyle: const TextStyle(color: Colors.white38),
              filled: true,
              fillColor: const Color(0xFF101322),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nameCtrl,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: 'Character Name',
              labelStyle: const TextStyle(color: Colors.white70),
              filled: true,
              fillColor: const Color(0xFF101322),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: CharacterBaseGroup.values.map((g) {
              final selected = g == _selectedGroup;
              return ChoiceChip(
                label: Text(g.name),
                selected: selected,
                onSelected: (_) => setState(() {
                  _selectedGroup = g;
                  _ageScale = (g == CharacterBaseGroup.kidsBoys || g == CharacterBaseGroup.kidsGirls)
                      ? 0.65
                      : 1.0;
                }),
                selectedColor: const Color(0xFF9C27B0),
                backgroundColor: const Color(0xFF101322),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          const Text('GENERATED ROLES (PREVIEW)', style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: roles.map((r) {
              final currentRole = _cast.isNotEmpty ? _cast[_activeSlotIndex].character.role : '';
              final active = r == currentRole;
              return ChoiceChip(
                label: Text(r, style: const TextStyle(fontSize: 11.5)),
                selected: active,
                onSelected: (_) => _applyEditorToActiveSlot(r),
                selectedColor: const Color(0xFF00ACC1),
                backgroundColor: const Color(0xFF101322),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Text(
            isFemale ? 'LADIES & GIRLS OUTFITS (AUTO-FIT)' : 'MEN & BOYS OUTFITS (AUTO-FIT)',
            style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 76,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: outfits.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final item = outfits[i];
                final active = item.name == _selectedOutfit;
                return InkWell(
                  onTap: () => setState(() => _selectedOutfit = item.name),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 128,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: active ? const Color(0xFF231638) : const Color(0xFF101322),
                      border: Border.all(color: active ? const Color(0xFFE040FB) : Colors.white12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(item.name, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 2),
                        Text('${item.subtitle} • ${(_ageScale * 100).round()}%', style: const TextStyle(color: Colors.white60, fontSize: 10.5)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          const Text('ANIMATED SCENE TEMPLATES', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          SizedBox(
            height: 82,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: filteredTemplates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final tpl = filteredTemplates[i];
                final active = tpl.id == _selectedTemplate.id;
                return InkWell(
                  onTap: () => setState(() => _selectedTemplate = tpl),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 148,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(colors: [tpl.startColor, tpl.endColor]),
                      border: Border.all(color: active ? const Color(0xFF00E5FF) : Colors.white12, width: active ? 1.8 : 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(tpl.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text('${tpl.durationSeconds}s • ${tpl.motionLabel}', style: const TextStyle(color: Colors.white70, fontSize: 10.5)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: _lockSceneCast,
            icon: Icon(_isSceneLocked ? Icons.lock : Icons.lock_open),
            label: Text(
              _isSceneLocked
                  ? 'Scene Cast Locked (${_cast.length} Actors)'
                  : 'Lock Scene Cast & Templates',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9C27B0),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }
}
