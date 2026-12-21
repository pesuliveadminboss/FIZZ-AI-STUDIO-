import 'package:flutter/material.dart';

class StoryEpisode {
  final int episodeNumber;
  final String title;
  final List<String> scenes;

  const StoryEpisode({
    required this.episodeNumber,
    required this.title,
    required this.scenes,
  });
}

class ScriptParserScreen extends StatefulWidget {
  final String? initialScript;
  final ValueChanged<List<StoryEpisode>>? onEpisodesGenerated;

  const ScriptParserScreen({
    super.key,
    this.initialScript,
    this.onEpisodesGenerated,
  });

  @override
  State<ScriptParserScreen> createState() => _ScriptParserScreenState();
}

class _ScriptParserScreenState extends State<ScriptParserScreen> {
  late final TextEditingController _scriptCtrl;
  List<StoryEpisode> _episodes = [];

  @override
  void initState() {
    super.initState();
    _scriptCtrl = TextEditingController(
      text: widget.initialScript ??
          'Scene 1: Morning in a quiet village, a young boy walks near the river.\n'
              'Scene 2: He finds a glowing compass under an old banyan tree.\n'
              '---\n'
              'Scene 1: Deep inside the dark forest, mist covers the path.\n'
              'Scene 2: He hears a distant drum and steps forward.',
    );
    _parseScript();
  }

  @override
  void dispose() {
    _scriptCtrl.dispose();
    super.dispose();
  }

  void _parseScript() {
    final raw = _scriptCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() => _episodes = []);
      widget.onEpisodesGenerated?.call([]);
      return;
    }

    final chunks = raw
        .split(RegExp(r'\n\s*---\s*\n|\n\s*Episode\s+\d+\s*:?', caseSensitive: false))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final parsed = <StoryEpisode>[];
    for (int i = 0; i < chunks.length; i++) {
      final lines = chunks[i]
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList();
      parsed.add(
        StoryEpisode(
          episodeNumber: i + 1,
          title: 'Episode ${i + 1}',
          scenes: lines,
        ),
      );
    }

    setState(() => _episodes = parsed);
    widget.onEpisodesGenerated?.call(parsed);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060714),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0F26),
        title: const Text('AI Script Parser & Episodes'),
        actions: [
          TextButton.icon(
            onPressed: _parseScript,
            icon: const Icon(Icons.auto_awesome, color: Color(0xFFFF8A4C)),
            label: const Text(
              'Split',
              style: TextStyle(color: Color(0xFFFF8A4C), fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Full Story / Scene Script (Use "---" for next Episode)',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Expanded(
              flex: 5,
              child: TextField(
                controller: _scriptCtrl,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: const TextStyle(color: Colors.white, fontSize: 14.5, height: 1.45),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF10132E),
                  hintText: 'Scene 1: ...\nScene 2: ...\n---\nScene 1: ...',
                  hintStyle: const TextStyle(color: Colors.white38),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFF4A7BFF)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: const Color(0xFF4A7BFF).withOpacity(0.5)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _parseScript,
              icon: const Icon(Icons.movie_creation_outlined),
              label: const Text('Generate Episodes & Scenes'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C4DFF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              flex: 4,
              child: _episodes.isEmpty
                  ? const Center(
                      child: Text(
                        'No episodes generated yet',
                        style: TextStyle(color: Colors.white54),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _episodes.length,
                      itemBuilder: (context, index) {
                        final ep = _episodes[index];
                        return Card(
                          color: const Color(0xFF121636),
                          margin: const EdgeInsets.only(bottom: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.white.withOpacity(0.08)),
                          ),
                          child: ExpansionTile(
                            initiallyExpanded: true,
                            title: Text(
                              '${ep.title} (${ep.scenes.length} Scenes)',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            children: ep.scenes
                                .asMap()
                                .entries
                                .map(
                                  (entry) => ListTile(
                                    dense: true,
                                    leading: CircleAvatar(
                                      radius: 13,
                                      backgroundColor: const Color(0xFF2979FF),
                                      child: Text(
                                        '${entry.key + 1}',
                                        style: const TextStyle(color: Colors.white, fontSize: 12),
                                      ),
                                    ),
                                    title: Text(
                                      entry.value,
                                      style: const TextStyle(color: Colors.white70),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
