import 'package:flutter/material.dart';
import 'block_1_intro_onboarding/intro_screen.dart';
import 'block_2_script_parser/script_parser_screen.dart';

void main() {
  runApp(const FizzAiStudioApp());
}

class FizzAiStudioApp extends StatelessWidget {
  const FizzAiStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FIZZ AI Studio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF060714),
      ),
      home: const _IntroGate(),
    );
  }
}

class _IntroGate extends StatefulWidget {
  const _IntroGate();

  @override
  State<_IntroGate> createState() => _IntroGateState();
}

class _IntroGateState extends State<_IntroGate> {
  bool _enteredStudio = false;

  @override
  Widget build(BuildContext context) {
    if (!_enteredStudio) {
      return FizzIntroScreen(
        onGetStarted: () {
          setState(() => _enteredStudio = true);
        },
      );
    }

    return const StudioHomeScreen();
  }
}

class StudioHomeScreen extends StatefulWidget {
  const StudioHomeScreen({super.key});

  @override
  State<StudioHomeScreen> createState() => _StudioHomeScreenState();
}

class _StudioHomeScreenState extends State<StudioHomeScreen> {
  final TextEditingController _quickScriptCtrl = TextEditingController();
  List<StoryEpisode> _episodes = [];
  int _navIndex = 0;

  @override
  void dispose() {
    _quickScriptCtrl.dispose();
    super.dispose();
  }

  void _openScriptParser({String? presetScript}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ScriptParserScreen(
          initialScript: (presetScript != null && presetScript.trim().isNotEmpty)
              ? presetScript
              : null,
          onEpisodesGenerated: (eps) {
            setState(() => _episodes = eps);
          },
        ),
      ),
    );
  }

  void _showComingSoon(String blockName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$blockName — Next block wiring ready'),
        backgroundColor: const Color(0xFF1A1F46),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060714),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B1E),
        elevation: 0,
        leadingWidth: 150,
        leading: const Padding(
          padding: EdgeInsets.only(left: 14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: Color(0xFF7C4DFF),
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
              SizedBox(width: 8),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hello,', style: TextStyle(fontSize: 11, color: Colors.white60)),
                  Text(
                    'Creator!',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFFFB300)),
            color: const Color(0xFF1D1708),
          ),
          child: const Text(
            'FIZZ AI Studio Pro',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFFFD54F)),
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFF141836),
              border: Border.all(color: const Color(0xFF4A7BFF).withOpacity(0.5)),
            ),
            child: const Text(
              '1,200 Credits',
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Colors.white),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFF311B92), Color(0xFF0D47A1)],
              ),
              border: Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.7)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'QUICK CREATE',
                  style: TextStyle(fontSize: 11, letterSpacing: 1.1, color: Colors.white70),
                ),
                const SizedBox(height: 4),
                const Text(
                  'CREATE NEW AI VIDEO',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: Colors.white),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _quickScriptCtrl,
                  minLines: 4,
                  maxLines: 7,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFF0A0D24).withOpacity(0.85),
                    hintText: 'Scene 1: ...\nScene 2: ...\n---\nEpisode 2...',
                    hintStyle: const TextStyle(color: Colors.white38),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _openScriptParser(presetScript: _quickScriptCtrl.text),
                    icon: const Icon(Icons.auto_fix_high),
                    label: const Text('Generate Episodes & Scenes'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8E24AA),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'CREATION BLOCKS',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white70),
              ),
              if (_episodes.isNotEmpty)
                Text(
                  '${_episodes.length} Episodes Ready',
                  style: const TextStyle(fontSize: 12, color: Color(0xFFFF8A4C)),
                ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.25,
            children: [
              _BlockTile(
                badge: '2',
                title: 'AI Script Parser',
                subtitle: 'Story to Episode Scenes',
                icon: Icons.description_outlined,
                onTap: () => _openScriptParser(presetScript: _quickScriptCtrl.text),
              ),
              _BlockTile(
                badge: '3',
                title: 'Character Locker',
                subtitle: 'Cap, Dress & Actor Lock',
                icon: Icons.checkroom,
                onTap: () => _showComingSoon('Block 3: Character Locker'),
              ),
              _BlockTile(
                badge: '4',
                title: 'Scene Studio',
                subtitle: 'Village & Forest World',
                icon: Icons.landscape_outlined,
                onTap: () => _showComingSoon('Block 4: Scene Studio'),
              ),
              _BlockTile(
                badge: '5',
                title: 'Voice Studio',
                subtitle: 'Voice Track & Sync',
                icon: Icons.mic_none_rounded,
                onTap: () => _showComingSoon('Block 5: Voice Studio'),
              ),
              _BlockTile(
                badge: '6',
                title: 'Diamond HD Export',
                subtitle: 'Timeline & Render MP4',
                icon: Icons.diamond_outlined,
                onTap: () => _showComingSoon('Block 6: Diamond HD Export'),
              ),
              _BlockTile(
                badge: 'FX',
                title: 'AI Assets & Music',
                subtitle: 'BGM, SFX & VFX',
                icon: Icons.library_music_outlined,
                onTap: () => _showComingSoon('AI Assets & Music'),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        backgroundColor: const Color(0xFF0A0C20),
        selectedItemColor: const Color(0xFFFF8A4C),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        onTap: (i) {
          setState(() => _navIndex = i);
          if (i == 2) {
            _openScriptParser(presetScript: _quickScriptCtrl.text);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.movie_filter), label: 'Studio'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Characters'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle, size: 30), label: 'NEW'),
          BottomNavigationBarItem(icon: Icon(Icons.folder_outlined), label: 'Library'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}

class _BlockTile extends StatelessWidget {
  final String badge;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _BlockTile({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF111532),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: const Color(0xFF82B1FF), size: 28),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(0xFF252C5E),
                  ),
                  child: Text(badge, style: const TextStyle(fontSize: 11, color: Colors.white70)),
                ),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.white60),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
