import 'package:flutter/material.dart';
import 'character_locker_catalog.dart';
import 'character_locker_panels.dart';
import 'character_models.dart';
import 'templates_catalog_screen.dart';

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
  final TextEditingController _nameCtrl = TextEditingController(text: 'Aarav');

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
  String _outfitTab = 'MALE OUTFITS';
  int _selectedOutfitIndex = 0;
  int _selectedTemplateIndex = 0;

  final List _cast = [
    {'name': 'Aarav (Hero)', 'sub': 'Male Adult', 'role': 'Hero', 'base': 'Men'},
    {'name': 'Meera (Heroine)', 'sub': 'Female Adult', 'role': 'Heroine', 'base': 'Women'},
    {'name': 'Kavin (Boy)', 'sub': 'Kid Boy', 'role': 'Explorer', 'base': 'Kids: Boys'},
    {'name': 'Diya (Girl)', 'sub': 'Kid Girl', 'role': 'Princess', 'base': 'Kids: Girls'},
    {'name': 'Sheru (Lion)', 'sub': 'Animal', 'role': 'Guardian', 'base': 'Animals'},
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
    super.dispose();
  }

  void _addCharacter() {
    setState(() {
      final n = _cast.length + 1;
      _cast.add({
        'name': 'Actor $n',
        'sub': 'Custom Cast',
        'role': 'Villager',
        'base': 'Men',
      });
      _activeIndex = _cast.length - 1;
      _nameCtrl.text = 'Actor $n';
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
      final current = Map.from(_cast[_activeIndex] as Map);
      _cast[_activeIndex] = {
        'name': '$firstWord ($_selectedRole)',
        'sub': current['sub'] ?? 'Male Adult',
        'role': _selectedRole,
        'base': _selectedBase,
      };
    });
  }

  void _lockSceneCast() {
    final current =
        widget.initialState ?? CharacterLockerState(sceneNumber: _sceneNumber);
    final cb = widget.onSceneCastLocked;
    if (cb != null) {
      cb(current);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Scene $_sceneNumber Cast Locked (${_cast.length} Characters)'),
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
    final outfits = CharacterLockerCatalog.outfits;
    final templates = CharacterLockerCatalog.templates;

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
                'Scene $_sceneNumber Cast • 1500+ Assets',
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
              padding: const EdgeInsets.all(12),
              children: [
                LockerSectionCard(
                  title: 'COMPACT MULTI-CHARACTER SLIDING TABS (Scene $_sceneNumber Cast)',
                  subtitle: 'SLIDE TO CUSTOMIZE EACH CHARACTER (${_cast.length} Selected)',
                  child: SizedBox(
                    height: 104,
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
                              width: 78,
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
                              _activeIndex = i;
                              _nameCtrl.text = item['name'].toString().split(' ').first;
                            });
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 96,
                            padding: const EdgeInsets.all(8),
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
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: const Color(0xFF283548),
                                  child: Text(
                                    '${i + 1}',
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  item['name'].toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                                Text(
                                  '• ${item['sub']}',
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
                          hintText: 'Search 500+ Characters, Roles, Names & Outfits...',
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
                          'Matching Roles: ${filteredRoles.join(', ')}',
                          style: const TextStyle(fontSize: 10.5, color: Color(0xFF80DEEA)),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                LockerSectionCard(
                  title: 'ACTIVE CHARACTER SLIDER / CUSTOMIZATION (Character ${_activeIndex + 1}: ${_nameCtrl.text})',
                  subtitle: 'CUSTOMIZATION (${active['role']} • ${active['sub']})',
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
                        roleOptions: filteredRoles,
                        onBuildChanged: (v) => setState(() => _selectedBuild = v.toString()),
                        onHeightChanged: (v) => setState(() => _selectedHeight = v.toString()),
                        onRoleChanged: (v) => setState(() => _selectedRole = v.toString()),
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
                const SizedBox(height: 10),
                LockerSectionCard(
                  title: 'OUTFITS & DRESS CAROUSEL (Male & Female Separately)',
                  subtitle: 'DRESS & OUTFITS (Auto-Fitting to Scale)',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        children: ['MALE OUTFITS', 'FEMALE OUTFITS', 'KIDS OUTFITS'].map((tab) {
                          return ChoiceChip(
                            label: Text(tab, style: const TextStyle(fontSize: 10.5)),
                            selected: tab == _outfitTab,
                            onSelected: (_) => setState(() => _outfitTab = tab),
                            selectedColor: const Color(0xFF7B1FA2),
                            backgroundColor: const Color(0xFF13182A),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 106,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: outfits.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, i) {
                            final o = outfits[i] as Map;
                            final selected = i == _selectedOutfitIndex;
                            return InkWell(
                              onTap: () => setState(() => _selectedOutfitIndex = i),
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: 104,
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0E1322),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: selected ? const Color(0xFF00E5FF) : Colors.white12,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF1C2338),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Center(
                                          child: Icon(Icons.checkroom, color: Color(0xFF80DEEA)),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      o['title'].toString(),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                                    ),
                                    Text(
                                      o['fit'].toString(),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 9, color: Colors.white54),
                                    ),
                                  ],
                                ),
                              ),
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
                  subtitle: 'SCENE TEMPLATES (1,000+ Scenes) • 6s CAMERA MOTION',
                  child: SizedBox(
                    height: 92,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: templates.length + 1,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        if (i == templates.length) {
                          return InkWell(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const TemplatesCatalogScreen(),
                                ),
                              );
                            },
                            child: Container(
                              width: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xFF141B2D),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.white24),
                              ),
                              child: const Center(
                                child: Text('All 1000+', style: TextStyle(fontSize: 11, color: Color(0xFF00E5FF))),
                              ),
                            ),
                          );
                        }
                        final t = templates[i] as Map;
                        final selected = i == _selectedTemplateIndex;
                        return InkWell(
                          onTap: () => setState(() => _selectedTemplateIndex = i),
                          child: Container(
                            width: 124,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                colors: [t['start'] as Color, t['end'] as Color],
                              ),
                              border: Border.all(
                                color: selected ? const Color(0xFF00E5FF) : Colors.white12,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  t['title'].toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                                Text(
                                  t['meta'].toString(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 9.5, color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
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
