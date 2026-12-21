import 'package:flutter/material.dart';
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

  final List _quickPresets = [
    'Aarav',
    'Meera',
    'Kavin',
    'Diya',
    'Sheru Lion',
    'Businessman',
    'Detective',
    'Police',
  ];

  final List _outfits = [
    {'title': 'Coat Suit / Blazer', 'fit': 'Fits Man & Boy'},
    {'title': 'Traditional Kurta', 'fit': 'Fits Man & Boy'},
    {'title': 'Sherwani / Festive', 'fit': 'Fits Man & Boy'},
    {'title': 'Casual Denim Jacket', 'fit': 'Fits Man & Boy'},
    {'title': 'Forest Ranger / Khaki', 'fit': 'Fits Man & Boy'},
    {'title': 'Police Uniform', 'fit': 'Fits Man & Boy'},
    {'title': 'Sports / Hoodie Set', 'fit': 'Fits Man & Boy'},
  ];

  final List _templates = [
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

  @override
  Widget build(BuildContext context) {
    final active = _cast[_activeIndex];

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
                _SectionCard(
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
                        final item = _cast[i];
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
                _SectionCard(
                  title: 'SEARCH & PRESETS BAR',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _searchCtrl,
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                        decoration: InputDecoration(
                          isDense: true,
                          prefixIcon: const Icon(Icons.search, color: Colors.white54, size: 18),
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
                        children: _quickPresets.map((p) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF151B2E),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white12),
                            ),
                            child: Text(p.toString(), style: const TextStyle(fontSize: 10.5, color: Colors.white70)),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _SectionCard(
                  title: 'ACTIVE CHARACTER SLIDER / CUSTOMIZATION (Character ${_activeIndex + 1}: ${_nameCtrl.text})',
                  subtitle: 'CUSTOMIZATION (${active['role']} • ${active['sub']})',
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final viewer = _ViewerPanel(
                        buildValue: _selectedBuild,
                        heightValue: _selectedHeight,
                        nameCtrl: _nameCtrl,
                        roleValue: _selectedRole,
                        onBuildChanged: (v) => setState(() => _selectedBuild = v),
                        onHeightChanged: (v) => setState(() => _selectedHeight = v),
                        onRoleChanged: (v) => setState(() => _selectedRole = v),
                      );
                      final controls = _ControlsPanel(
                        base: _selectedBase,
                        era: _selectedEra,
                        role: _selectedRole,
                        emotion: _selectedEmotion,
                        ageScale: _selectedAgeScale,
                        onBase: (v) => setState(() => _selectedBase = v),
                        onEra: (v) => setState(() => _selectedEra = v),
                        onRole: (v) => setState(() => _selectedRole = v),
                        onEmotion: (v) => setState(() => _selectedEmotion = v),
                        onAgeScale: (v) => setState(() => _selectedAgeScale = v),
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
                _SectionCard(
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
                          itemCount: _outfits.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, i) {
                            final o = _outfits[i];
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
                _SectionCard(
                  title: 'PROCEDURAL SCENE TEMPLATES (Compact Preview)',
                  subtitle: 'SCENE TEMPLATES (1,000+ Scenes) • 6s CAMERA MOTION',
                  child: SizedBox(
                    height: 92,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _templates.length + 1,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        if (i == _templates.length) {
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
                        final t = _templates[i];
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

class _SectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const _SectionCard({required this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF101322),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.4),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(subtitle!, style: const TextStyle(fontSize: 9.5, color: Colors.white54)),
          ],
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _ViewerPanel extends StatelessWidget {
  final String buildValue;
  final String heightValue;
  final TextEditingController nameCtrl;
  final String roleValue;
  final ValueChanged<String> onBuildChanged;
  final ValueChanged<String> onHeightChanged;
  final ValueChanged<String> onRoleChanged;

  const _ViewerPanel({
    required this.buildValue,
    required this.heightValue,
    required this.nameCtrl,
    required this.roleValue,
    required this.onBuildChanged,
    required this.onHeightChanged,
    required this.onRoleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0E1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 84,
            height: 196,
            decoration: BoxDecoration(
              color: const Color(0xFF151C2E),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.accessibility_new, size: 54, color: Color(0xFFFFD54F)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Width/Build presets', style: TextStyle(fontSize: 10, color: Colors.white60)),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: ['Lean', 'Fit', 'Stout / Heavy', 'Muscular'].map((b) {
                    return ChoiceChip(
                      label: Text(b, style: const TextStyle(fontSize: 9.5)),
                      selected: b == buildValue,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => onBuildChanged(b),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 6),
                const Text('Height', style: TextStyle(fontSize: 10, color: Colors.white60)),
                Wrap(
                  spacing: 4,
                  children: ['Tall', 'Medium', 'Short'].map((h) {
                    return ChoiceChip(
                      label: Text(h, style: const TextStyle(fontSize: 9.5)),
                      selected: h == heightValue,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => onHeightChanged(h),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: nameCtrl,
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                  decoration: const InputDecoration(
                    isDense: true,
                    labelText: 'Custom Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: roleValue,
                  isDense: true,
                  dropdownColor: const Color(0xFF13182A),
                  decoration: const InputDecoration(
                    isDense: true,
                    labelText: 'Role / Archetype',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Hero', 'Businessman', 'Farmer', 'Police', 'Doctor']
                      .map((r) => DropdownMenuItem(value: r, child: Text(r, style: const TextStyle(fontSize: 12))))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) onRoleChanged(v);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlsPanel extends StatelessWidget {
  final String base;
  final String era;
  final String role;
  final String emotion;
  final String ageScale;
  final ValueChanged<String> onBase;
  final ValueChanged<String> onEra;
  final ValueChanged<String> onRole;
  final ValueChanged<String> onEmotion;
  final ValueChanged<String> onAgeScale;

  const _ControlsPanel({
    required this.base,
    required this.era,
    required this.role,
    required this.emotion,
    required this.ageScale,
    required this.onBase,
    required this.onEra,
    required this.onRole,
    required this.onEmotion,
    required this.onAgeScale,
  });

  Widget _chipGroup(
    String label,
    List items,
    String active,
    ValueChanged<String> onPick,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white60)),
        const SizedBox(height: 4),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: items.map((item) {
            final labelText = item.toString();
            return ChoiceChip(
              label: Text(labelText, style: const TextStyle(fontSize: 9.5)),
              selected: labelText == active,
              visualDensity: VisualDensity.compact,
              onSelected: (_) => onPick(labelText),
            );
          }).toList(),
        ),
        const SizedBox(height: 6),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0E1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chipGroup('Base', ['Men', 'Women', 'Kids: Boys', 'Kids: Girls', 'Animals', 'Fruits'], base, onBase),
          _chipGroup('Era & Style', ['Traditional', 'Modern', 'Fantasy', 'Cyber', 'Vintage'], era, onEra),
          _chipGroup('Profession / Role', ['Hero', 'Businessman', 'Farmer', 'Police', 'Doctor'], role, onRole),
          _chipGroup('Emotion & Acting', ['Brave', 'Smiling / Joy', 'Angry', 'Crying', 'Thinking'], emotion, onEmotion),
          _chipGroup('Age & Physical Scale', ['Adult (100% Fit)', 'Senior', 'Teen', 'Child / Kid'], ageScale, onAgeScale),
        ],
      ),
    );
  }
}
