import 'package:flutter/material.dart';
import 'character_locker_panels.dart';

Future<void> showVfxTemplatesSheet(
  BuildContext context, {
  required List templates,
  required int selectedIndex,
  required Function onSelectIndex,
}) async {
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
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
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
                        selected: realIdx == selectedIndex,
                        onTap: () {
                          onSelectIndex(realIdx);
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
