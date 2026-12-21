import 'package:flutter/material.dart';

// Block 1
import 'block_1_intro_onboarding/intro_screen.dart';

// Block 2
import 'block_2_script_parser/script_parser_screen.dart';

// Block 3 (15 files)
import 'block_3_character_locker/animals_fruits_roles_data.dart';
import 'block_3_character_locker/caps_headgear_picker.dart';
import 'block_3_character_locker/character_locker_screen.dart';
import 'block_3_character_locker/character_models.dart';
import 'block_3_character_locker/kids_boys_roles_data.dart';
import 'block_3_character_locker/kids_girls_roles_data.dart';
import 'block_3_character_locker/ladies_outfits_data.dart';
import 'block_3_character_locker/men_outfits_data.dart';
import 'block_3_character_locker/men_roles_data.dart';
import 'block_3_character_locker/outfits_hub_screen.dart';
import 'block_3_character_locker/presets_screen.dart';
import 'block_3_character_locker/search_presets_bar.dart';
import 'block_3_character_locker/sliding_scene_cast_tabs.dart';
import 'block_3_character_locker/templates_catalog_screen.dart';
import 'block_3_character_locker/women_roles_data.dart';

/// Keeps all 15 Block 3 modules referenced so analyzer stays clean.
const List<Type> block3Modules = [
  CharacterLockerState,
  CharacterLockerScreen,
  SlidingSceneCastTabs,
  SearchPresetsBar,
  PresetsScreen,
  MenRolesData,
  WomenRolesData,
  KidsBoysRolesData,
  KidsGirlsRolesData,
  AnimalsFruitsRolesData,
  OutfitsHubScreen,
  MenOutfitsData,
  LadiesOutfitsData,
  CapsHeadgearScreen,
  TemplatesCatalogScreen,
];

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
        scaffoldBackgroundColor: const Color(0xFF070812),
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

class _RoughProject {
  final String title;
  final String meta;
  final double progress;
  final IconData icon;

  const _RoughProject({
    required this.title,
    required this.meta,
    required this.progress,
    required this.icon,
  });
}

class StudioHomeScreen extends StatefulWidget {
  const StudioHomeScreen({super.key});

  @override
  State<StudioHomeScreen> createState() => _StudioHomeScreenState();
}

class _StudioHomeScreenState extends State<StudioHomeScreen> {
  final TextEditingController _quickScriptCtrl = TextEditingController();
  List<StoryEpisode> _episodes = [];
  CharacterLockerState _lockedCastState = const CharacterLockerState(sceneNumber: 1);
  int _navIndex = 0;

  final List<_RoughProject> _recentProjects = [
    const _RoughProject(
      title: 'Village Legend - Ep 1',
      meta: '0:45 • Rough Draft',
      progress: 0.85,
      icon: Icons.holiday_village_outlined,
    ),
    const _RoughProject(
      title: 'Forest Quest - Ep 2',
      meta: '1:12 • Script Saved',
      progress: 0.45,
      icon: Icons.forest_outlined,
    ),
  ];

  @override
  void dispose() {
    _quickScriptCtrl.dispose();
    super.dispose();
  }

  void _syncRoughDraft(List<StoryEpisode> eps) {
    setState(() {
      _episodes = eps;
      if (eps.isNotEmpty) {
        final firstScenes = eps.first.scenes.length;
        final draft = _RoughProject(
          title: 'Story Draft - ${eps.length} Ep',
          meta: '$firstScenes Scenes • Rough Save',
          progress: (eps.length * 0.35).clamp(0.25, 0.95),
          icon: Icons.edit_note_rounded,
        );
        _recentProjects.removeWhere((p) => p.title.startsWith('Story Draft'));
        _recentProjects.insert(0, draft);
      }
    });
  }

  void _openScriptParser({String? presetScript}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ScriptParserScreen(
          initialScript: (presetScript != null && presetScript.trim().isNotEmpty)
              ? presetScript
              : null,
          onEpisodesGenerated: _syncRoughDraft,
        ),
      ),
    );
  }

  void _openCharacterLocker() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CharacterLockerScreen(
          initialState: _lockedCastState,
          onSceneCastLocked: (state) {
            setState(() => _lockedCastState = state);
          },
        ),
      ),
    );
  }

  void _showComingSoon(String blockName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$blockName — Next block wiring ready'),
        backgroundColor: const Color(0xFF17192B),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lockedCount = _lockedCastState.cast.length;
    final characterSubtitle = lockedCount > 0
        ? '$lockedCount Cast Locked • Scene ${_lockedCastState.sceneNumber}'
        : 'Create & Lock AI Actors';

    return Scaffold(
      backgroundColor: const Color(0xFF070812),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090B16),
        elevation: 0,
        leadingWidth: 146,
        leading: const Padding(
          padding: EdgeInsets.only(left: 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: Color(0xFF8E24AA),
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
            border: Border.all(color: const Color(0xFFFFB300).withOpacity(0.85)),
            color: const Color(0xFF19140A),
          ),
          child: const Text(
            'FIZZ AI Studio Pro',
            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFFFFD54F)),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFF131627),
              border: Border.all(color: const Color(0xFF64B5F6).withOpacity(0.4)),
            ),
            child: const Text(
              '1,200 Credits',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white),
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
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF281238),
                  Color(0xFF0E162B),
                  Color(0xFF0B2533),
                ],
              ),
              border: Border.all(
                color: const Color(0xFFE040FB).withOpacity(0.75),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE040FB).withOpacity(0.22),
                  blurRadius: 24,
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: const Color(0xFF00E5FF).withOpacity(0.16),
                  blurRadius: 24,
                  offset: const Offset(6, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Quick Create',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ),
                const SizedBox(height: 2),
                const Center(
                  child: Text(
                    'CREATE NEW AI VIDEO',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _quickScriptCtrl,
                  minLines: 4,
                  maxLines: 7,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFF0C0E1B).withOpacity(0.88),
                    hintText: 'Scene 1: ...\nScene 2: ...\n---\nEpisode 2...',
                    hintStyle: const TextStyle(color: Colors.white38),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.white.withOpacity(0.14)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.white.withOpacity(0.14)),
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
                      backgroundColor: const Color(0xFF9C27B0),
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
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 0.7),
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
            childAspectRatio: 1.24,
            children: [
              _BlockTile(
                badge: '2',
                title: 'AI Script Parser',
                subtitle: 'Story to Scene Breakdown',
                icon: Icons.description_outlined,
                glowColor: const Color(0xFFB388FF),
                onTap: () => _openScriptParser(presetScript: _quickScriptCtrl.text),
              ),
              _BlockTile(
                badge: '3',
                title: 'Character Locker',
                subtitle: characterSubtitle,
                icon: Icons.checkroom,
                glowColor: const Color(0xFFE040FB),
                onTap: _openCharacterLocker,
              ),
              _BlockTile(
                badge: '4',
                title: 'Scene Studio',
                subtitle: 'Village, Forest & World Gen',
                icon: Icons.landscape_outlined,
                glowColor: const Color(0xFF4DD0E1),
                onTap: () => _showComingSoon('Block 4: Scene Studio'),
              ),
              _BlockTile(
                badge: '5',
                title: 'Voice Studio',
                subtitle: 'AI Dubbing & Voice Sync',
                icon: Icons.mic_none_rounded,
                glowColor: const Color(0xFFCE93D8),
                onTap: () => _showComingSoon('Block 5: Voice Studio'),
              ),
              _BlockTile(
                badge: '6',
                title: 'Diamond HD Export',
                subtitle: 'Scene Sequence & MP4',
                icon: Icons.diamond_outlined,
                glowColor: const Color(0xFF40C4FF),
                onTap: () => _showComingSoon('Block 6: Diamond HD Export'),
              ),
              _BlockTile(
                badge: 'FX',
                title: 'AI Assets & Music',
                subtitle: 'BGM, SFX & VFX Studio',
                icon: Icons.library_music_outlined,
                glowColor: const Color(0xFFFF8A65),
                onTap: () => _showComingSoon('AI Assets & Music'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'RECENT PROJECTS (ROUGH DRAFTS)',
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 0.7),
          ),
          const SizedBox(height: 10),
          ..._recentProjects.map(
            (proj) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color(0xFF10121F),
                border: Border.all(color: Colors.white.withOpacity(0.11)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF311B92), Color(0xFF006064)],
                      ),
                    ),
                    child: Icon(proj.icon, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          proj.title,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          proj.meta,
                          style: const TextStyle(color: Colors.white60, fontSize: 12),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: proj.progress,
                            minHeight: 5,
                            backgroundColor: Colors.white12,
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFCE93D8)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () => _openScriptParser(presetScript: _quickScriptCtrl.text),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white70,
                      side: BorderSide(color: Colors.white.withOpacity(0.22)),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    ),
                    child: const Text('Draft', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        backgroundColor: const Color(0xFF090B16),
        selectedItemColor: const Color(0xFFE040FB),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        onTap: (i) {
          setState(() => _navIndex = i);
          if (i == 1) {
            _openCharacterLocker();
          } else if (i == 2) {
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
  final Color glowColor;
  final VoidCallback onTap;

  const _BlockTile({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.glowColor,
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
          color: const Color(0xFF10121F),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
          boxShadow: [
            BoxShadow(
              color: glowColor.withOpacity(0.08),
              blurRadius: 14,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: glowColor, size: 28),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(0xFF1C2036),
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
                
