import 'package:flutter/material.dart';
import 'character_locker_catalog.dart';
import 'character_locker_panels.dart';
import 'character_models.dart';

class CharacterLockerScreen extends StatefulWidget {
  final CharacterLockerState? initialState;
  final Function? onSceneCastLocked;

  const CharacterLockerScreen({
    super.key,
    this.initialState,
    this.onSceneCastLocked,
  });

  @override
  State<CharacterLockerScreen> createState() => _CharacterLockerScreenState();
}

class _CharacterLockerScreenState extends State<CharacterLockerScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final TextEditingController _nameCtrl = TextEditingController(text: 'Character 1');
  final ScrollController _listCtrl = ScrollController();
  final GlobalKey _editorKey = GlobalKey();

  late int _sceneNumber;
  int _activeIndex = 0;
  String _searchQuery = '';
  String? _selectedPreset;

  String _selectedBase = 'Men';
  String _selectedEra = 'Traditional';
  String _selectedRole = 'Hero';
  String _selectedEmotion = 'Brave';
  String _selectedAgeScale = 'Adult (100% Fit)';
  String _selectedBuild = 'Fit';
  String _selectedHeight = 'Medium';
  String _selectedSkinTone = 'brown';
  String _outfitTab = 'MALE OUTFITS';
  int _selectedOutfitIndex = 0;
  int _selectedTemplateIndex = 0;

  final List _cast = [
    {
      'name': 'Character 1',
      'sub': 'Male Adult',
      'role': 'Hero',
      'base': 'Men',
      'build': 'Fit',
      'height': 'Medium',
      'skin': 'brown',
      'outfitIndex': 0,
    },
  ];

  @override
  void initState() {
    super.initState();
    _sceneNumber = widget.initialState?.sceneNumber ?? 1;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _nameCtrl.dispose();
    _listCtrl.dispose();
    super.dispose();
  }

  void _syncActiveToState(int index) {
    final item = Map.from(_cast[index] as Map);
    _activeIndex = index;
    _nameCtrl.text = (item['name'] ?? 'Character ${index + 1}').toString();
    _selectedBase = (item['base'] ?? 'Men').toString();
    _selectedRole = (item['role'] ?? 'Hero').toString();
    _selectedBuild = (item['build'] ?? 'Fit').toString();
    _selectedHeight = (item['height'] ?? 'Medium').toString();
    _selectedSkinTone = (item['skin'] ?? 'brown').toString();
    final oIdx = item['outfitIndex'];
    if (oIdx is int) {
      _selectedOutfitIndex = oIdx;
    }
  }

  void _saveCurrentCharacter({bool moveNext = false}) {
    final cleanName = _nameCtrl.text.trim().isEmpty
        ? 'Character ${_activeIndex + 1}'
        : _nameCtrl.text.trim();
    _cast[_activeIndex] = {
      'name': cleanName,
      'sub': '$_selectedBase • $_selectedHeight',
      'role': _selectedRole,
      'base': _selectedBase,
      'build': _selectedBuild,
      'height': _selectedHeight,
      'skin': _selectedSkinTone,
      'outfitIndex': _selectedOutfitIndex,
    };

    if (moveNext) {
      if (_activeIndex + 1 < _cast.length) {
        _syncActiveToState(_activeIndex + 1);
      } else {
        final nextSlot = _cast.length + 1;
        _cast.add({
          'name': 'Character $nextSlot',
          'sub': 'Male Adult • Medium',
          'role': 'Hero',
          'base': 'Men',
          'build': 'Fit',
          'height': 'Medium',
          'skin': 'brown',
          'outfitIndex': 0,
        });
        _syncActiveToState(_cast.length - 1);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved & moved to Character ${_activeIndex + 1}'),
          backgroundColor: const Color(0xFF17192B),
        ),
      );
    }
  }

  void _scrollToEditor() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _editorKey.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _openEditCharacterDialog(int index) async {
    setState(() {
      _saveCurrentCharacter(moveNext: false);
      _syncActiveToState(index);
    });
    _scrollToEditor();

    final editCtrl = TextEditingController(text: _nameCtrl.text);
    final updatedName = await showDialog<String>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF12172A),
          title: Text(
            'Edit Character ${index + 1}',
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
          content: TextField(
            controller: editCtrl,
            autofocus: true,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: const InputDecoration(
              labelText: 'Character Name',
              labelStyle: TextStyle(color: Colors.white54),
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(editCtrl.text.trim()),
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );

    if (updatedName != null && updatedName.isNotEmpty) {
      setState(() {
        _nameCtrl.text = updatedName;
        _saveCurrentCharacter(moveNext: false);
      });
    }
  }

  Future<void> _openAllVfxTemplatesSheet(List templates) async {
    String selectedCat = 'All';
    String query = '';
    final cats = ['All', 'Village', 'Forest', 'Street', 'Desert', 'Royal Hall', 'Space'];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0B0E1A),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            final filtered = [];
            for (int i = 0; i < templates.length; i++) {
              final t = templates[i] as Map;
              final catOk = selectedCat == 'All' || t['category'] == selectedCat;
              final qOk = query.trim().isEmpty ||
                  t['title'].toString().toLowerCase().contains(query.toLowerCase()) ||
                  t['meta'].toString().toLowerCase().contains(query.toLowerCase());
              if (catOk && qOk) {
                filtered.add({'index': i, 'data': t});
              }
            }

            return SizedBox(
              height: MediaQuery.of(ctx).size.height * 0.78,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'VFX Scene Templates (${templates.length}+)',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white70),
                          onPressed: () => Navigator.of(ctx).pop(),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: TextField(
                      onChanged: (v) => setSheetState(() => query = v),
                      style: const TextStyle(color: Colors.white, fontSize: 12.5),
                      decoration: InputDecoration(
                        isDense: true,
                        prefixIcon: const Icon(Icons.search, color: Colors.white54, size: 18),
                        hintText: 'Search 240+ VFX templates...',
                        hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                        filled: true,
                        fillColor: const Color(0xFF13192C),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      scrollDirection: Axis.horizontal,
                      itemCount: cats.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 6),
                      itemBuilder: (ctx, i) {
                        final c = cats[i];
                        return ChoiceChip(
                          label: Text(c, style: const TextStyle(fontSize: 10.5)),
                          selected: selectedCat == c,
                          onSelected: (_) => setSheetState(() => selectedCat = c),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.35,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (ctx, i) {
                        final entry = filtered[i] as Map;
                        final realIdx = entry['index'] as int;
                        final t = entry['data'] as Map;
                        return SceneTemplatePreviewCard(
                          template: t,
                          selected: realIdx == _selectedTemplateIndex,
                          onTap: () {
                            setState(() => _selectedTemplateIndex = realIdx);
                            Navigator.of(ctx).pop();
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _addCharacter() {
    setState(() {
      _saveCurrentCharacter(moveNext: false);
      final n = _cast.length + 1;
      _cast.add({
        'name': 'Character $n',
        'sub': 'Male Adult • Medium',
        'role': 'Hero',
        'base': 'Men',
        'build': 'Fit',
        'height': 'Medium',
        'skin': 'brown',
        'outfitIndex': 0,
      });
      _syncActiveToState(_cast.length - 1);
    });
  }

  void _applyPreset(String preset) {
    setState(() {
      _selectedPreset = preset;
      _searchQuery = preset;
      _searchCtrl.text = preset;
      _selectedRole = CharacterLockerCatalog.detectRoleFromPreset(
        preset,
        _selectedRole,
      );
      final firstWord = preset.split(' ').first;
      _nameCtrl.text = firstWord;
      _saveCurrentCharacter(moveNext: false);
    });
  }
  CharacterBaseGroup _mapBaseGroup(String base) {
    if (base == 'Women') return CharacterBaseGroup.women;
    if (base == 'Kids: Boys') return CharacterBaseGroup.kidsBoys;
    if (base == 'Kids: Girls') return CharacterBaseGroup.kidsGirls;
    if (base == 'Animals') return CharacterBaseGroup.animals;
    if (base == 'Fruits') return CharacterBaseGroup.fruits;
    return CharacterBaseGroup.men;
  }

  CharacterEraStyle _mapEraStyle(String era) {
    final lower = era.toLowerCase();
    if (lower == 'modern') return CharacterEraStyle.modern;
    if (lower == 'fantasy') return CharacterEraStyle.fantasy;
    if (lower == 'cyber') return CharacterEraStyle.cyber;
    if (lower == 'vintage') return CharacterEraStyle.vintage;
    if (lower == 'retro') return CharacterEraStyle.retro;
    return CharacterEraStyle.traditional;
  }

  BodyBuild _mapBuild(String build) {
    final lower = build.toLowerCase();
    if (lower.contains('lean')) return BodyBuild.lean;
    if (lower.contains('stout') || lower.contains('heavy')) return BodyBuild.stout;
    if (lower.contains('muscular')) return BodyBuild.muscular;
    return BodyBuild.fit;
  }

  BodyHeight _mapHeight(String height) {
    final lower = height.toLowerCase();
    if (lower == 'short') return BodyHeight.short;
    if (lower == 'tall') return BodyHeight.tall;
    return BodyHeight.medium;
  }

  ActingEmotion _mapEmotion(String emotion) {
    final lower = emotion.toLowerCase();
    if (lower.contains('smile') || lower.contains('joy')) return ActingEmotion.smiling;
    if (lower.contains('angry')) return ActingEmotion.angry;
    if (lower.contains('cry')) return ActingEmotion.crying;
    if (lower.contains('think')) return ActingEmotion.thinking;
    return ActingEmotion.brave;
  }

  OutfitCategory _mapOutfitCategory(String tab) {
    if (tab == 'FEMALE OUTFITS') return OutfitCategory.female;
    if (tab == 'KIDS OUTFITS') return OutfitCategory.kids;
    return OutfitCategory.male;
  }

  CameraMotion _mapMotion(String meta) {
    final lower = meta.toLowerCase();
    if (lower.contains('pan left')) return CameraMotion.panLeft;
    if (lower.contains('zoom')) return CameraMotion.slowZoomIn;
    if (lower.contains('dolly')) return CameraMotion.dollyPush;
    if (lower.contains('orbit')) return CameraMotion.orbitPan;
    if (lower.contains('track')) return CameraMotion.trackingShot;
    return CameraMotion.panRight;
  }

  CharacterLockerState _buildLockedState() {
    _saveCurrentCharacter(moveNext: false);
    final outfits = CharacterLockerCatalog.outfitsForTab(_outfitTab);
    final safeOutfitIdx = _selectedOutfitIndex.clamp(0, outfits.length - 1);
    final activeOutfit = outfits[safeOutfitIdx] as Map;
    final outfitItem = OutfitItem(
      id: 'outfit_$_outfitTab\_$safeOutfitIdx',
      name: activeOutfit['title'].toString(),
      category: _mapOutfitCategory(_outfitTab),
      subtitle: activeOutfit['fit'].toString(),
      icon: Icons.checkroom,
      primaryColor: (activeOutfit['color'] as Color?) ?? const Color(0xFF283593),
    );

    final templates = CharacterLockerCatalog.templates;
    final safeTplIdx = _selectedTemplateIndex.clamp(0, templates.length - 1);
    final tplMap = templates[safeTplIdx] as Map;
    final selectedTemplate = SceneTemplateItem(
      id: 'tpl_$safeTplIdx',
      title: tplMap['title'].toString(),
      category: tplMap['sceneType']?.toString() ?? 'scene',
      weather: tplMap['meta'].toString(),
      durationSeconds: 6,
      motion: _mapMotion(tplMap['meta'].toString()),
      startColor: (tplMap['start'] as Color?) ?? const Color(0xFF3E2723),
      endColor: (tplMap['end'] as Color?) ?? const Color(0xFF1B5E20),
      icon: Icons.movie_filter,
    );

    final members = <SceneCastMember>[];
    for (int i = 0; i < _cast.length; i++) {
      final item = _cast[i] as Map;
      final variant = CharacterVariant(
        id: 'cast_${_sceneNumber}_${i + 1}',
        displayName: (item['name'] ?? 'Character ${i + 1}').toString(),
        baseGroup: _mapBaseGroup((item['base'] ?? 'Men').toString()),
        eraStyle: _mapEraStyle(_selectedEra),
        role: (item['role'] ?? 'Hero').toString(),
        emotion: _mapEmotion(_selectedEmotion),
        build: _mapBuild((item['build'] ?? 'Fit').toString()),
        height: _mapHeight((item['height'] ?? 'Medium').toString()),
        ageScale: _selectedAgeScale.contains('Child') ? 0.75 : 1.0,
        outfitId: outfitItem.id,
        outfitName: outfitItem.name,
        headgearId: 'none',
        headgearName: 'None',
        accentColor: outfitItem.primaryColor,
      );
      members.add(
        SceneCastMember(
          slotNumber: i + 1,
          character: variant,
          isLocked: true,
        ),
      );
    }

    return CharacterLockerState(
      sceneNumber: _sceneNumber,
      cast: members,
      selectedTemplate: selectedTemplate,
      isSceneLocked: true,
    );
  }

  void _lockSceneCast() {
    final lockedState = _buildLockedState();
    final cb = widget.onSceneCastLocked;
    if (cb != null) {
      cb(lockedState);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Scene $_sceneNumber Locked & Exported (${lockedState.cast.length} Cast • ${lockedState.selectedTemplate?.title ?? 'Scene'})',
        ),
        backgroundColor: const Color(0xFF17192B),
      ),
    );
  }

  List _toStringList(List raw) {
    final out = [];
    for (final item in raw) {
      out.add(item.toString());
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final active = _cast[_activeIndex] as Map;
    final filteredPresets = _toStringList(
      CharacterLockerCatalog.filterPresets(_searchQuery),
    );
    final filteredRoles = _toStringList(
      CharacterLockerCatalog.filterRoles(_searchQuery, _selectedRole),
    );
    final outfits = CharacterLockerCatalog.outfitsForTab(_outfitTab);
    final safeOutfitIdx = _selectedOutfitIndex.clamp(0, outfits.length - 1);
    final activeOutfit = outfits[safeOutfitIdx] as Map;
    final templates = CharacterLockerCatalog.templates;
    final previewCount = templates.length < 6 ? templates.length : 6;

    return Scaffold(
      backgroundColor: const Color(0xFF070812),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B16),
        elevation: 0,
        title: Row(
          children: [
            const Text(
              'Character Locker',
              style: TextStyle(
                color: Color(0xFFE040FB),
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF1D1430),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE040FB).withOpacity(0.5)),
              ),
              child: Text(
                'Scene $_sceneNumber Cast • ${templates.length}+ VFX',
                style: const TextStyle(fontSize: 10.5),
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF12172A),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF40C4FF).withOpacity(0.45)),
            ),
            child: const Center(
              child: Text(
                '1,200 Credits',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              controller: _listCtrl,
              padding: const EdgeInsets.all(12),
              children: [
                LockerSectionCard(
                  title: 'COMPACT MULTI-CHARACTER SLIDING TABS (Scene $_sceneNumber Cast)',
                  subtitle: 'SLIDE TO CUSTOMIZE EACH CHARACTER (${_cast.length} Selected)',
                  child: SizedBox(
                    height: 118,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _cast.length + 1,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        if (i == _cast.length) {
                          return InkWell(
                            onTap: _addCharacter,
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 84,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0E1220),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.white24),
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add, color: Colors.white70),
                                  SizedBox(height: 4),
                                  Text(
                                    '+ Add\nCharacter',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 10.5, color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        final item = _cast[i] as Map;
                        final selected = i == _activeIndex;
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _saveCurrentCharacter(moveNext: false);
                              _syncActiveToState(i);
                            });
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 110,
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: selected ? const Color(0xFF132238) : const Color(0xFF101423),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selected ? const Color(0xFF00E5FF) : Colors.white12,
                                width: selected ? 1.6 : 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    CircleAvatar(
                                      radius: 13,
                                      backgroundColor: const Color(0xFF283548),
                                      child: Text(
                                        '${i + 1}',
                                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () => _openEditCharacterDialog(i),
                                      borderRadius: BorderRadius.circular(6),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF2A1940),
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(color: const Color(0xFFE040FB).withOpacity(0.6)),
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.edit, size: 10, color: Color(0xFFE040FB)),
                                            SizedBox(width: 2),
                                            Text('Edit', style: TextStyle(fontSize: 9, color: Colors.white)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item['name'].toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                                Text(
                                  '• ${item['role']}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 9.5, color: Colors.white60),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                LockerSectionCard(
                  title: 'SEARCH & PRESETS BAR',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _searchCtrl,
                        onChanged: (value) => setState(() => _searchQuery = value),
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                        decoration: InputDecoration(
                          isDense: true,
                          prefixIcon: const Icon(Icons.search, color: Colors.white54, size: 18),
                          suffixIcon: _searchQuery.isEmpty
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.close, color: Colors.white54, size: 16),
                                  onPressed: () => setState(() {
                                    _searchQuery = '';
                                    _selectedPreset = null;
                                    _searchCtrl.clear();
                                  }),
                                ),
                          hintText: 'Search 100+ Roles, Names & Outfits...',
                          hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                          filled: true,
                          fillColor: const Color(0xFF0B0E1A),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: filteredPresets.map((p) {
                          final label = p.toString();
                          final selected = label == _selectedPreset;
                          return InkWell(
                            onTap: () => _applyPreset(label),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: selected ? const Color(0xFF1D2F4A) : const Color(0xFF151B2E),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selected ? const Color(0xFF00E5FF) : Colors.white12,
                                ),
                              ),
                              child: Text(
                                label,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: selected ? Colors.white : Colors.white70,
                                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      if (_searchQuery.trim().isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Matching Roles (${filteredRoles.length}): ${filteredRoles.take(8).join(', ')}',
                          style: const TextStyle(fontSize: 10.5, color: Color(0xFF80DEEA)),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  key: _editorKey,
                  child: LockerSectionCard(
                    title: 'ACTIVE CHARACTER SLIDER / CUSTOMIZATION (Character ${_activeIndex + 1}: ${_nameCtrl.text})',
                    subtitle: 'CUSTOMIZATION (${active['role']} • $_selectedSkinTone)',
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final viewer = LockerViewerPanel(
                          buildValue: _selectedBuild,
                          heightValue: _selectedHeight,
                          nameCtrl: _nameCtrl,
                          roleValue: _selectedRole,
                          baseValue: _selectedBase,
                          eraValue: _selectedEra,
                          emotionValue: _selectedEmotion,
                          skinToneKey: _selectedSkinTone,
                          outfitColor: activeOutfit['color'] as Color?,
                          outfitStyle: activeOutfit['style']?.toString(),
                          outfitTitle: activeOutfit['title']?.toString(),
                          roleOptions: filteredRoles,
                          onBuildChanged: (v) => setState(() => _selectedBuild = v.toString()),
                          onHeightChanged: (v) => setState(() => _selectedHeight = v.toString()),
                          onRoleChanged: (v) => setState(() => _selectedRole = v.toString()),
                          onSkinToneChanged: (v) => setState(() => _selectedSkinTone = v.toString()),
                          onContinueSave: () => setState(() => _saveCurrentCharacter(moveNext: true)),
                        );
                        final controls = LockerControlsPanel(
                          base: _selectedBase,
                          era: _selectedEra,
                          role: _selectedRole,
                          emotion: _selectedEmotion,
                          ageScale: _selectedAgeScale,
                          roleOptions: filteredRoles,
                          onBase: (v) => setState(() => _selectedBase = v.toString()),
                          onEra: (v) => setState(() => _selectedEra = v.toString()),
                          onRole: (v) => setState(() => _selectedRole = v.toString()),
                          onEmotion: (v) => setState(() => _selectedEmotion = v.toString()),
                          onAgeScale: (v) => setState(() => _selectedAgeScale = v.toString()),
                        );
                        if (constraints.maxWidth > 540) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: viewer),
                              const SizedBox(width: 10),
                              Expanded(child: controls),
                            ],
                          );
                        }
                        return Column(
                          children: [viewer, const SizedBox(height: 10), controls],
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                LockerSectionCard(
                  title: 'OUTFITS & DRESS CAROUSEL (Male & Female Separately)',
                  subtitle: 'DRESS & OUTFITS (Auto-Fitting to Scale) • ${activeOutfit['title']}',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        children: ['MALE OUTFITS', 'FEMALE OUTFITS', 'KIDS OUTFITS'].map((tab) {
                          return ChoiceChip(
                            label: Text(tab, style: const TextStyle(fontSize: 10.5)),
                            selected: tab == _outfitTab,
                            onSelected: (_) => setState(() {
                              _outfitTab = tab;
                              _selectedOutfitIndex = 0;
                            }),
                            selectedColor: const Color(0xFF7B1FA2),
                            backgroundColor: const Color(0xFF13182A),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 112,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: outfits.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, i) {
                            final o = outfits[i] as Map;
                            return OutfitPreviewCard(
                              outfit: o,
                              selected: i == safeOutfitIdx,
                              onTap: () => setState(() => _selectedOutfitIndex = i),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                LockerSectionCard(
                  title: 'PROCEDURAL SCENE TEMPLATES (Compact Preview)',
                  subtitle: 'SCENE TEMPLATES (${templates.length}+ VFX Scenes) • 4s–6s CAMERA MOTION',
                  child: SizedBox(
                    height: 98,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: previewCount + 1,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        if (i == previewCount) {
                          return InkWell(
                            onTap: () => _openAllVfxTemplatesSheet(templates),
                            child: Container(
                              width: 96,
                              decoration: BoxDecoration(
                                color: const Color(0xFF141B2D),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.white24),
                              ),
                              child: Center(
                                child: Text(
                                  'All ${templates.length}+',
                                  style: const TextStyle(fontSize: 11, color: Color(0xFF00E5FF)),
                                ),
                              ),
                            ),
                          );
                        }
                        final t = templates[i] as Map;
                        return SceneTemplatePreviewCard(
                          template: t,
                          selected: i == _selectedTemplateIndex,
                          onTap: () => setState(() => _selectedTemplateIndex = i),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(colors: [Color(0xFF00BCD4), Color(0xFF9C27B0)]),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: _lockSceneCast,
                    icon: const Icon(Icons.lock, size: 18),
                    label: Text(
                      'Save & Lock Scene $_sceneNumber Cast (${_cast.length} Characters Locked)',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
