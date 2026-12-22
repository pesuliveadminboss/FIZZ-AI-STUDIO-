class LockerEthnoBeastPanel extends StatelessWidget {
  final String languageCode;
  final String ethnicityKey;
  final String beastHeadKey;
  final bool syncMorphWithLanguage;
  final Function onLanguageChanged;
  final Function onEthnicityChanged;
  final Function onBeastHeadChanged;
  final Function onSyncToggle;

  const LockerEthnoBeastPanel({
    super.key,
    required this.languageCode,
    required this.ethnicityKey,
    required this.beastHeadKey,
    required this.syncMorphWithLanguage,
    required this.onLanguageChanged,
    required this.onEthnicityChanged,
    required this.onBeastHeadChanged,
    required this.onSyncToggle,
  });

  @override
  Widget build(BuildContext context) {
    return LockerSectionCard(
      title: '25+ LANGUAGES, ETHNO-FACIAL MORPH & BEAST MODE',
      subtitle: 'Default: English • Priority: Tamil & Indian + Global • Beast Head on Human Body',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Auto-sync face morph with language',
                style: TextStyle(fontSize: 11, color: Colors.white70),
              ),
              Switch(
                value: syncMorphWithLanguage,
                activeColor: const Color(0xFF00E5FF),
                onChanged: (v) => onSyncToggle(v),
              ),
            ],
          ),
          const Text('Language (25)', style: TextStyle(fontSize: 10, color: Colors.white60)),
          const SizedBox(height: 6),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: CharacterLockerCatalog.languages25.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, i) {
                final lang = CharacterLockerCatalog.languages25[i] as Map;
                final code = lang['code'].toString();
                final selected = code == languageCode;
                return ChoiceChip(
                  label: Text(lang['name'].toString(), style: const TextStyle(fontSize: 10)),
                  selected: selected,
                  selectedColor: const Color(0xFF00838F),
                  onSelected: (_) => onLanguageChanged(code),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          const Text('Face Structure / Ethnicity Morph', style: TextStyle(fontSize: 10, color: Colors.white60)),
          const SizedBox(height: 4),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: CharacterLockerCatalog.ethnicityMorphs.map((m) {
              final map = m as Map;
              final key = map['key'].toString();
              return ChoiceChip(
                label: Text(map['label'].toString(), style: const TextStyle(fontSize: 9.5)),
                selected: key == ethnicityKey,
                onSelected: (_) => onEthnicityChanged(key),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          const Text('Beast Mode (Animal Head on Human Body)', style: TextStyle(fontSize: 10, color: Colors.white60)),
          const SizedBox(height: 4),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: CharacterLockerCatalog.beastHeads.map((b) {
              final map = b as Map;
              final key = map['key'].toString();
              return ChoiceChip(
                label: Text(map['label'].toString(), style: const TextStyle(fontSize: 9.5)),
                selected: key == beastHeadKey,
                selectedColor: const Color(0xFF7B1FA2),
                onSelected: (_) => onBeastHeadChanged(key),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
