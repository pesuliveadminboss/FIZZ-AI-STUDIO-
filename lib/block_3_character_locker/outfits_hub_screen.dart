import 'package:flutter/material.dart';
import 'character_models.dart';
import 'men_outfits_data.dart';
import 'ladies_outfits_data.dart';

/// Hub screen for choosing Male, Female, or Kids outfits with auto-fit scaling.
class OutfitsHubScreen extends StatefulWidget {
  final CharacterBaseGroup activeGroup;
  final double initialScale;
  final String? selectedOutfitId;
  final void Function(OutfitItem outfit, double fitScale) onOutfitSelected;

  const OutfitsHubScreen({
    super.key,
    required this.activeGroup,
    required this.initialScale,
    required this.onOutfitSelected,
    this.selectedOutfitId,
  });

  @override
  State<OutfitsHubScreen> createState() => _OutfitsHubScreenState();
}

class _OutfitsHubScreenState extends State<OutfitsHubScreen> {
  late int _tabIndex;
  late double _fitScale;
  String? _selectedId;

  @override
  void initState() {
    super.initState();
    _fitScale = widget.initialScale.clamp(0.55, 1.15);
    _selectedId = widget.selectedOutfitId;
    if (widget.activeGroup == CharacterBaseGroup.women ||
        widget.activeGroup == CharacterBaseGroup.kidsGirls) {
      _tabIndex = 1;
    } else if (widget.activeGroup == CharacterBaseGroup.kidsBoys) {
      _tabIndex = 2;
    } else {
      _tabIndex = 0;
    }
  }

  List<OutfitItem> _currentItems() {
    if (_tabIndex == 1) {
      return LadiesOutfitsData.getAllOutfits();
    }
    if (_tabIndex == 2) {
      return [
        ...MenOutfitsData.getKidsBoyOutfits(),
        ...LadiesOutfitsData.getKidsGirlOutfits(),
      ];
    }
    return MenOutfitsData.getAllOutfits();
  }

  @override
  Widget build(BuildContext context) {
    final items = _currentItems();

    return Scaffold(
      backgroundColor: const Color(0xFF070812),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B16),
        title: const Text('Dress Outfits & Auto-Fit'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
            child: Row(
              children: [
                _buildTabChip('Male Outfits', 0),
                const SizedBox(width: 8),
                _buildTabChip('Ladies Outfits', 1),
                const SizedBox(width: 8),
                _buildTabChip('Kids Fit', 2),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFF101322),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Smart Fit Scale',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${(_fitScale * 100).round()}%',
                      style: const TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Slider(
                  value: _fitScale,
                  min: 0.55,
                  max: 1.15,
                  activeColor: const Color(0xFFE040FB),
                  onChanged: (v) => setState(() => _fitScale = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(14),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.35,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final isSelected = item.id == _selectedId;
                return InkWell(
                  onTap: () {
                    setState(() => _selectedId = item.id);
                    widget.onOutfitSelected(item, _fitScale);
                    Navigator.of(context).pop();
                  },
                  borderRadius: BorderRadius.circular(13),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      color: isSelected
                          ? const Color(0xFF231638)
                          : const Color(0xFF101322),
                      border: Border.all(
                        color: isSelected ? item.primaryColor : Colors.white12,
                        width: isSelected ? 1.8 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(item.icon, color: item.primaryColor, size: 22),
                        const Spacer(),
                        Text(
                          item.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${item.subtitle} • ${(_fitScale * 100).round()}%',
                          style: const TextStyle(color: Colors.white60, fontSize: 10.5),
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

  Widget _buildTabChip(String label, int index) {
    final active = _tabIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() {
          _tabIndex = index;
          if (index == 2 && _fitScale > 0.75) {
            _fitScale = 0.65;
          }
        }),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: active ? const Color(0xFF8E24AA) : const Color(0xFF101322),
            border: Border.all(
              color: active ? const Color(0xFFE040FB) : Colors.white12,
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
