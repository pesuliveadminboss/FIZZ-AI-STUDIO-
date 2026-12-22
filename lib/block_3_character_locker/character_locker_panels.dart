import 'package:flutter/material.dart';

class LockerSectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const LockerSectionCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
  });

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
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.4,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: const TextStyle(fontSize: 9.5, color: Colors.white54),
            ),
          ],
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class LockerViewerPanel extends StatelessWidget {
  final String buildValue;
  final String heightValue;
  final TextEditingController nameCtrl;
  final String roleValue;
  final List roleOptions;
  final Function onBuildChanged;
  final Function onHeightChanged;
  final Function onRoleChanged;

  const LockerViewerPanel({
    super.key,
    required this.buildValue,
    required this.heightValue,
    required this.nameCtrl,
    required this.roleValue,
    required this.roleOptions,
    required this.onBuildChanged,
    required this.onHeightChanged,
    required this.onRoleChanged,
  });

  @override
  Widget build(BuildContext context) {
    final options = [];
    for (final item in roleOptions) {
      final text = item.toString();
      if (!options.contains(text)) {
        options.add(text);
      }
    }
    if (!options.contains(roleValue)) {
      options.insert(0, roleValue);
    }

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
            child: const Icon(
              Icons.accessibility_new,
              size: 54,
              color: Color(0xFFFFD54F),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Width/Build presets',
                  style: TextStyle(fontSize: 10, color: Colors.white60),
                ),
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
                const Text(
                  'Height',
                  style: TextStyle(fontSize: 10, color: Colors.white60),
                ),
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
                DropdownButtonFormField(
                  value: roleValue,
                  isDense: true,
                  dropdownColor: const Color(0xFF13182A),
                  decoration: const InputDecoration(
                    isDense: true,
                    labelText: 'Role / Archetype',
                    border: OutlineInputBorder(),
                  ),
                  items: options
                      .map(
                        (r) => DropdownMenuItem(
                          value: r.toString(),
                          child: Text(r.toString(), style: const TextStyle(fontSize: 12)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) onRoleChanged(v.toString());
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

class LockerControlsPanel extends StatelessWidget {
  final String base;
  final String era;
  final String role;
  final String emotion;
  final String ageScale;
  final List roleOptions;
  final Function onBase;
  final Function onEra;
  final Function onRole;
  final Function onEmotion;
  final Function onAgeScale;

  const LockerControlsPanel({
    super.key,
    required this.base,
    required this.era,
    required this.role,
    required this.emotion,
    required this.ageScale,
    required this.roleOptions,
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
    Function onPick,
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
            final text = item.toString();
            return ChoiceChip(
              label: Text(text, style: const TextStyle(fontSize: 9.5)),
              selected: text == active,
              visualDensity: VisualDensity.compact,
              onSelected: (_) => onPick(text),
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
          _chipGroup(
            'Base',
            ['Men', 'Women', 'Kids: Boys', 'Kids: Girls', 'Animals', 'Fruits'],
            base,
            onBase,
          ),
          _chipGroup(
            'Era & Style',
            ['Traditional', 'Modern', 'Fantasy', 'Cyber', 'Vintage'],
            era,
            onEra,
          ),
          _chipGroup('Profession / Role', roleOptions, role, onRole),
          _chipGroup(
            'Emotion & Acting',
            ['Brave', 'Smiling / Joy', 'Angry', 'Crying', 'Thinking'],
            emotion,
            onEmotion,
          ),
          _chipGroup(
            'Age & Physical Scale',
            ['Adult (100% Fit)', 'Senior', 'Teen', 'Child / Kid'],
            ageScale,
            onAgeScale,
          ),
        ],
      ),
    );
  }
}
