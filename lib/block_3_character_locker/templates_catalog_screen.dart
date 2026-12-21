import 'package:flutter/material.dart';

class TemplatesCatalogScreen extends StatefulWidget {
  final String? selectedTemplateId;
  final Function? onTemplateSelected;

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

  final List _categories = [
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

  final List _motions = [
    'Pan Right',
    'Slow Zoom',
    'Dolly Push',
    'Orbit Pan',
    'Crane Up',
    'Tilt Arc',
  ];

  final List _allTemplates = [];

  @override
  void initState() {
    super.initState();
    final sceneCategories = _categories.skip(1).toList();
    for (var c = 0; c < sceneCategories.length; c++) {
      final cat = sceneCategories[c].toString();
      for (var i = 1; i <= 64; i++) {
        final motion = _motions[(c + i) % _motions.length].toString();
        _allTemplates.add({
          'id': '${cat.toLowerCase()}_$i',
          'title': '$cat Scene $i',
          'category': cat,
          'motion': motion,
          'duration': '6s',
        });
      }
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List _getFilteredTemplates() {
    final q = _searchCtrl.text.trim().toLowerCase();
    final out = [];
    for (final tpl in _allTemplates) {
      final title = tpl['title'].toString();
      final category = tpl['category'].toString();
      final motion = tpl['motion'].toString();
      final matchesCategory =
          _selectedCategory == 'All' || category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          title.toLowerCase().contains(q) ||
          category.toLowerCase().contains(q) ||
          motion.toLowerCase().contains(q);
      if (matchesCategory && matchesQuery) {
        out.add(tpl);
      }
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final templates = _getFilteredTemplates();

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
                final cat = _categories[index].toString();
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
                final id = tpl['id'].toString();
                final title = tpl['title'].toString();
                final category = tpl['category'].toString();
                final motion = tpl['motion'].toString();
                final duration = tpl['duration'].toString();
                final isSelected = id == widget.selectedTemplateId;
                return InkWell(
                  onTap: () {
                    final cb = widget.onTemplateSelected;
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
                        color: isSelected ? const Color(0xFF00E5FF) : Colors.white12,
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
                              duration,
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
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '$category • $motion',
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
