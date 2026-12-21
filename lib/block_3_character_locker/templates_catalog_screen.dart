import 'package:flutter/material.dart';
import 'character_models.dart';
import 'character_locker_screen.dart';

/// Catalog screen for browsing and selecting 1,000+ animated scene templates.
class TemplatesCatalogScreen extends StatefulWidget {
  final String? selectedTemplateId;
  final ValueChanged<SceneTemplateItem> onTemplateSelected;

  const TemplatesCatalogScreen({
    super.key,
    required this.onTemplateSelected,
    this.selectedTemplateId,
  });

  @override
  State<TemplatesCatalogScreen> createState() => _TemplatesCatalogScreenState();
}

class _TemplatesCatalogScreenState extends State<TemplatesCatalogScreen> {
  late final List<SceneTemplateItem> _allTemplates;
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

  @override
  void initState() {
    super.initState();
    _allTemplates = Block3DynamicGenerator.generateTemplates();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<SceneTemplateItem> get _filteredTemplates {
    final q = _searchCtrl.text.trim().toLowerCase();
    return _allTemplates.where((tpl) {
      final matchesCategory =
          _selectedCategory == 'All' || tpl.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          tpl.title.toLowerCase().contains(q) ||
          tpl.category.toLowerCase().contains(q) ||
          tpl.motionLabel.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final templates = _filteredTemplates;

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
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final selected = cat == _selectedCategory;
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
              itemBuilder: (context, index) {
                final tpl = templates[index];
                final isSelected = tpl.id == widget.selectedTemplateId;
                return InkWell(
                  onTap: () {
                    widget.onTemplateSelected(tpl);
                    Navigator.of(context).pop();
                  },
                  borderRadius: BorderRadius.circular(13),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      gradient: LinearGradient(
                        colors: [tpl.startColor, tpl.endColor],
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
                            Icon(tpl.icon, color: const Color(0xFF00E5FF), size: 20),
                            Text(
                              '${tpl.durationSeconds}s',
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
                          '${tpl.category} • ${tpl.motionLabel}',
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
