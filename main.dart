import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'services/app_state.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/level_screen.dart';
import 'screens/daily_level_screen.dart';
import 'screens/forbidden_zone_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/ai_mentor_screen.dart';
import 'screens/journey_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.background,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const AriseApp());
}

class AriseApp extends StatelessWidget {
  const AriseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'ARISE',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const MainShell(),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static final List<Widget> _screens = [
    const HomeScreen(),
    const LevelScreen(),
    const DailyLevelScreen(),
    const ForbiddenZoneScreen(),
    const LeaderboardScreen(),
    const AiMentorScreen(),
    const JourneyScreen(),
  ];

  void _onNavTap(int index) {
    if (_currentIndex != index) {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasBadge = context.select<AppState, bool>(
      (app) => app.user.isDangerZone || app.user.isCorrupted,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      // Removed the SafeArea wrapping IndexedStack
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(
            top: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        // SafeArea is now inside the Container, preventing top UI compression
        child: SafeArea(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  _NavItem(
                    icon: Icons.dashboard_rounded,
                    label: 'DASHBOARD',
                    active: _currentIndex == 0,
                    onTap: () => _onNavTap(0),
                  ),
                  _NavItem(
                    icon: Icons.star_rounded,
                    label: 'LEVEL',
                    active: _currentIndex == 1,
                    onTap: () => _onNavTap(1),
                  ),
                  _NavItem(
                    icon: Icons.track_changes_rounded,
                    label: 'DAILY',
                    active: _currentIndex == 2,
                    onTap: () => _onNavTap(2),
                  ),
                  _NavItem(
                    icon: Icons.block_rounded,
                    label: 'FORBIDDEN',
                    active: _currentIndex == 3,
                    onTap: () => _onNavTap(3),
                    badge: hasBadge ? '!' : null,
                    badgeColor: AppColors.danger,
                  ),
                  _NavItem(
                    icon: Icons.emoji_events_rounded,
                    label: 'ARENA',
                    active: _currentIndex == 4,
                    onTap: () => _onNavTap(4),
                  ),
                  _NavItem(
                    icon: Icons.psychology_rounded,
                    label: 'MENTOR',
                    active: _currentIndex == 5,
                    onTap: () => _onNavTap(5),
                  ),
                  _NavItem(
                    icon: Icons.show_chart_rounded,
                    label: 'JOURNEY',
                    active: _currentIndex == 6,
                    onTap: () => _onNavTap(6),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  final String? badge;
  final Color? badgeColor;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
    this.badge,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = active ? AppColors.primary : AppColors.textMuted;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color:
              active ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: color, size: 22),
                if (badge != null)
                  Positioned(
                    top: -6,
                    right: -10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: badgeColor ?? AppColors.primary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        badge!,
                        style: GoogleFonts.rajdhani(
                          color: Colors.black,
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: GoogleFonts.rajdhani(
                color: color,
                fontSize: 9,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
