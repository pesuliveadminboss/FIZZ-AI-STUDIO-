import 'package:flutter/material.dart';

class SceneTemplateEntry {
  final String id;
  final String title;
  final String category;
  final String motion;
  final String duration;

  const SceneTemplateEntry({
    required this.id,
    required this.title,
    required this.category,
    required this.motion,
    required this.duration,
  });
}

class TemplatesCatalogScreen extends StatefulWidget {
  final String? selectedTemplateId;
  final void Function(SceneTemplateEntry)? onTemplateSelected;

  const TemplatesCatalogScreen({
    super.key,
    this.onTemplateSelected,
    this.selectedTemplateId,
  });

  @override
  State<TemplatesCatalogScreen> createState() => _TemplatesCatalogScreenState();
}

class _TemplatesCatalogScreenState extends State<TemplatesCatalogScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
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

  static const List<String> _motions = [
    'Pan Right',
    'Slow Zoom',
    'Dolly Push',
    'Orbit Pan',
    'Crane Up',
    'Tilt Arc',
  ];

  late final List<SceneTemplateEntry> _allTemplates = _buildTemplates();

  static List<SceneTemplateEntry> _buildTemplates() {
    final List<SceneTemplateEntry> items = [];
    final List<String> sceneCategories = _categories.skip(1).toList();
    for (int c = 0; c < sceneCategories.length; c++) {
      final String cat = sceneCategories[c];
      for (int i = 1; i <= 64; i++) {
        final String motion = _motions[(c + i) % _motions.length];
        items.add(
          SceneTemplateEntry(
            id: '${cat.toLowerCase()}_$i',
            title: '$cat Scene $i',
            category: cat,
            motion: motion,
            duration: '6s',
          ),
        );
      }
    }
    return items;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<SceneTemplateEntry> get _filteredTemplates {
    final String q = _searchCtrl.text.trim().toLowerCase();
    return _allTemplates.where((SceneTemplateEntry tpl) {
      final bool matchesCategory =
          _selectedCategory == 'All' || tpl.category == _selectedCategory;
      final bool matchesQuery = q.isEmpty ||
          tpl.title.toLowerCase().contains(q) ||
          tpl.category.toLowerCase().contains(q) ||
          tpl.motion.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<SceneTemplateEntry> templates = _filteredTemplates;

    return Scaffold(
      backgroundColor: const Color(0xFF070812),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B16),
        title: Text('Scene Templates (${_allTemplates.length}+)'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.movie_filter, color: Color(0xFF00E5FF)),
                hintText: 'Search village, rain, space, pan right...',
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF101322),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white12),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (BuildContext context, int index) {
                final String cat = _categories[index];
                final bool selected = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat, style: const TextStyle(fontSize: 11.5)),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                  selectedColor: const Color(0xFF00ACC1),
                  backgroundColor: const Color(0xFF101322),
                  visualDensity: VisualDensity.compact,
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(14),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.38,
              ),
              itemCount: templates.length,
              itemBuilder: (BuildContext context, int index) {
                final SceneTemplateEntry tpl = templates[index];
                final bool isSelected = tpl.id == widget.selectedTemplateId;
                return InkWell(
                  onTap: () {
                    final void Function(SceneTemplateEntry)? cb =
                        widget.onTemplateSelected;
                    if (cb != null) {
                      cb(tpl);
                    }
                    Navigator.of(context).pop();
                  },
                  borderRadius: BorderRadius.circular(13),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1B2340), Color(0xFF0D1221)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF00E5FF)
                            : Colors.white12,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              Icons.movie_creation_outlined,
                              color: Color(0xFF00E5FF),
                              size: 20,
                            ),
                            Text(
                              tpl.duration,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          tpl.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${tpl.category} • ${tpl.motion}',
                          style: const TextStyle(color: Colors.white70, fontSize: 10.5),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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
    );
  }
}
