import 'package:flutter/material.dart';
import 'character_models.dart';

/// Compact horizontal sliding tabs for managing multiple characters in a scene.
class SlidingSceneCastTabs extends StatelessWidget {
  final List<SceneCastMember> cast;
  final int activeIndex;
  final ValueChanged<int> onSelectIndex;
  final VoidCallback onAddCast;
  final ValueChanged<int>? onRemoveCast;

  const SlidingSceneCastTabs({
    super.key,
    required this.cast,
    required this.activeIndex,
    required this.onSelectIndex,
    required this.onAddCast,
    this.onRemoveCast,
  });

  String _groupBadge(CharacterBaseGroup group) {
    switch (group) {
      case CharacterBaseGroup.men:
        return 'MAN';
      case CharacterBaseGroup.women:
        return 'WOMAN';
      case CharacterBaseGroup.kidsBoys:
        return 'BOY';
      case CharacterBaseGroup.kidsGirls:
        return 'GIRL';
      case CharacterBaseGroup.animals:
        return 'ANIMAL';
      case CharacterBaseGroup.fruits:
        return 'FRUIT';
    }
  }

  IconData _groupIcon(CharacterBaseGroup group) {
    switch (group) {
      case CharacterBaseGroup.men:
        return Icons.man;
      case CharacterBaseGroup.women:
        return Icons.woman;
      case CharacterBaseGroup.kidsBoys:
        return Icons.boy;
      case CharacterBaseGroup.kidsGirls:
        return Icons.girl;
      case CharacterBaseGroup.animals:
        return Icons.pets;
      case CharacterBaseGroup.fruits:
        return Icons.eco;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'SELECTED SCENE CAST (SLIDE TO EDIT)',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              '${cast.length} Active',
              style: const TextStyle(
                fontSize: 11.5,
                color: Color(0xFF00E5FF),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 86,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: cast.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index == cast.length) {
                return InkWell(
                  onTap: onAddCast,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: 102,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: const Color(0xFF0E1120),
                      border: Border.all(
                        color: const Color(0xFF00E5FF).withOpacity(0.45),
                      ),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_circle_outline, color: Color(0xFF00E5FF), size: 22),
                        SizedBox(height: 4),
                        Text(
                          'Add Cast',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final member = cast[index];
              final char = member.character;
              final isActive = index == activeIndex;

              return InkWell(
                onTap: () => onSelectIndex(index),
                borderRadius: BorderRadius.circular(14),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 138,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: isActive
                        ? const Color(0xFF221438)
                        : const Color(0xFF101322),
                    border: Border.all(
                      color: isActive ? char.accentColor : Colors.white12,
                      width: isActive ? 1.8 : 1,
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: char.accentColor.withOpacity(0.28),
                              blurRadius: 12,
                            ),
                          ]
                        : null,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 11,
                            backgroundColor: char.accentColor.withOpacity(0.22),
                            child: Icon(
                              _groupIcon(char.baseGroup),
                              size: 13,
                              color: char.accentColor,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: Colors.white.withOpacity(0.08),
                            ),
                            child: Text(
                              '${member.slotNumber} • ${_groupBadge(char.baseGroup)}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
                          if (onRemoveCast != null && cast.length > 1)
                            GestureDetector(
                              onTap: () => onRemoveCast!(index),
                              child: const Icon(
                                Icons.close,
                                size: 14,
                                color: Colors.white54,
                              ),
                            ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        char.displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${char.outfitName} • ${(char.ageScale * 100).round()}%',
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 10,
                        ),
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
    );
  }
}
