import 'package:flutter/material.dart';
import 'character_locker_panels.dart';

class CharacterLockerCastBar extends StatelessWidget {
  final int sceneNumber;
  final List cast;
  final int activeIndex;
  final VoidCallback onAddCharacter;
  final Function onSelectCharacter;
  final Function onEditCharacter;

  const CharacterLockerCastBar({
    super.key,
    required this.sceneNumber,
    required this.cast,
    required this.activeIndex,
    required this.onAddCharacter,
    required this.onSelectCharacter,
    required this.onEditCharacter,
  });

  @override
  Widget build(BuildContext context) {
    return LockerSectionCard(
      title: 'COMPACT MULTI-CHARACTER SLIDING TABS (Scene $sceneNumber Cast)',
      subtitle: 'SLIDE TO CUSTOMIZE EACH CHARACTER (${cast.length} Selected)',
      child: SizedBox(
        height: 118,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: cast.length + 1,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, i) {
            if (i == cast.length) {
              return InkWell(
                onTap: onAddCharacter,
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
            final item = cast[i] as Map;
            final selected = i == activeIndex;
            return InkWell(
              onTap: () => onSelectCharacter(i),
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
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => onEditCharacter(i),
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
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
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
    );
  }
}

Future<String?> showCharacterEditDialog(
  BuildContext context, {
  required int index,
  required String currentName,
}) async {
  final editCtrl = TextEditingController(text: currentName);
  return showDialog<String>(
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
}
