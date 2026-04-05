// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../models/task_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool _showWeekly = false;

  // Breathing animation controller
  late AnimationController _breathController;
  late Animation<double> _breathAnim;
  bool _breathActive = false;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _breathAnim = Tween<double>(begin: 0.82, end: 1.12).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breathController.dispose();
    super.dispose();
  }

  void _toggleBreath() {
    setState(() => _breathActive = !_breathActive);
    if (_breathActive) {
      _breathController.repeat(reverse: true);
    } else {
      _breathController.stop();
      _breathController.value = 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final user = state.user;
    final tasks = _showWeekly ? state.weeklyTasks : state.dailyTasks;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ── TOP NAV ──
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [AppColors.warning, AppColors.secondary],
                    ).createShader(bounds),
                    child: Text(
                      'ARISE',
                      style: GoogleFonts.orbitron(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.15),
                          border: Border.all(
                              color: AppColors.warning.withOpacity(0.35)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Text('🔥', style: TextStyle(fontSize: 12)),
                            const SizedBox(width: 5),
                            Text(
                              '${user.streakDays}',
                              style: GoogleFonts.barlowCondensed(
                                color: AppColors.warning,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Center(
                          child: Text(
                            user.name[0],
                            style: const TextStyle(
                                fontSize: 14, color: AppColors.textPrimary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── SCROLLABLE CONTENT ──
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),

                    // 1. QUOTE CARD
                    if (state.showMotivationalQuote)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.warning.withOpacity(0.07),
                              AppColors.secondary.withOpacity(0.04),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                              color: AppColors.warning.withOpacity(0.2)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '⚡ DAILY FUEL',
                              style: GoogleFonts.barlowCondensed(
                                color: AppColors.warning,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              state.currentQuote,
                              style: GoogleFonts.spaceGrotesk(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                                height: 1.55,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: state.nextQuote,
                              child: Text(
                                'NEXT QUOTE →',
                                style: GoogleFonts.barlowCondensed(
                                  color: AppColors.warning,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // 2. GLOWING LEVEL CARD
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                            color: AppColors.secondary.withOpacity(0.25)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.secondary.withOpacity(0.07),
                            blurRadius: 30,
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 1,
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Colors.white.withOpacity(0.15),
                                  Colors.transparent
                                ],
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: AppColors.secondary, width: 2),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          AppColors.secondary.withOpacity(0.2),
                                      blurRadius: 20,
                                    )
                                  ],
                                  gradient: RadialGradient(
                                    colors: [
                                      AppColors.secondary.withOpacity(0.2),
                                      AppColors.secondary.withOpacity(0.04),
                                    ],
                                    center: const Alignment(-0.3, -0.3),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'LVL',
                                      style: GoogleFonts.orbitron(
                                        color: AppColors.secondary,
                                        fontSize: 8,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                    Text(
                                      '${user.level}',
                                      style: GoogleFonts.orbitron(
                                        color: AppColors.secondary,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                        height: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          user.name.toUpperCase(),
                                          style: GoogleFonts.barlowCondensed(
                                            color: AppColors.textPrimary,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 1,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: AppColors.secondary
                                                .withOpacity(0.1),
                                            border: Border.all(
                                                color: AppColors.secondary
                                                    .withOpacity(0.3)),
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            user.tierName,
                                            style: GoogleFonts.barlowCondensed(
                                              color: AppColors.secondary,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 1.5,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      user.mainObjective,
                                      style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.textSecondary,
                                        fontSize: 12,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '${user.totalXP}',
                                    style: GoogleFonts.orbitron(
                                      color: AppColors.secondary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  Text(
                                    'TOTAL XP',
                                    style: GoogleFonts.barlowCondensed(
                                      color: AppColors.textMuted,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.8,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // ── XP PROGRESS LABEL ROW ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'TO LEVEL ${user.level + 1}',
                                style: GoogleFonts.barlowCondensed(
                                  color: AppColors.textMuted,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.8,
                                ),
                              ),
                              Row(
                                children: [
                                  // Today's XP badge
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.accent.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                          color: AppColors.accent
                                              .withOpacity(0.35)),
                                    ),
                                    child: Text(
                                      '+${user.dailyXP} TODAY',
                                      style: GoogleFonts.barlowCondensed(
                                        color: AppColors.accent,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${user.xpInCurrentLevel} / ${user.xpForNextLevel} XP',
                                    style: GoogleFonts.barlowCondensed(
                                      color: AppColors.secondary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 7),

                          // ── SPLIT XP PROGRESS BAR ──
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final double totalWidth = constraints.maxWidth;
                              final int xpNeeded =
                                  user.xpForNextLevel.clamp(1, 999999);

                              // XP in this level earned BEFORE today
                              final int xpBeforeToday =
                                  (user.xpInCurrentLevel - user.dailyXP)
                                      .clamp(0, xpNeeded);

                              // Today's XP that fits within this level
                              final int todayXpClamped = user.dailyXP
                                  .clamp(0, xpNeeded - xpBeforeToday);

                              final double oldXpWidth =
                                  (xpBeforeToday / xpNeeded) * totalWidth;
                              final double todayXpWidth =
                                  (todayXpClamped / xpNeeded) * totalWidth;

                              return Stack(
                                children: [
                                  // Background track
                                  Container(
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: AppColors.border,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  // Old XP — muted gold gradient
                                  if (oldXpWidth > 0)
                                    Container(
                                      height: 8,
                                      width: oldXpWidth +
                                          (todayXpWidth > 0
                                              ? 6
                                              : 0), // slight overlap so no gap
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFF827717),
                                            AppColors.secondary,
                                          ],
                                        ),
                                      ),
                                    ),
                                  // Today's XP — bright cyan, starts right after old XP
                                  if (todayXpWidth > 0)
                                    Positioned(
                                      left: oldXpWidth,
                                      child: Container(
                                        height: 8,
                                        width: todayXpWidth,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: oldXpWidth > 0
                                                ? Radius.zero
                                                : const Radius.circular(6),
                                            bottomLeft: oldXpWidth > 0
                                                ? Radius.zero
                                                : const Radius.circular(6),
                                            topRight: const Radius.circular(6),
                                            bottomRight:
                                                const Radius.circular(6),
                                          ),
                                          // Glowing cyan for today's gain
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFF00B8D4),
                                              AppColors.accent,
                                              Color(0xFF80DEEA),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),

                          // ── LEGEND ──
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: AppColors.secondary,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'BEFORE TODAY',
                                style: GoogleFonts.barlowCondensed(
                                  color: AppColors.textMuted,
                                  fontSize: 9,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 10,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: AppColors.accent,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "TODAY'S GAIN",
                                style: GoogleFonts.barlowCondensed(
                                  color: AppColors.accent,
                                  fontSize: 9,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // 3. DAILY XP CARD
                    Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 13),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "TODAY'S XP",
                                style: GoogleFonts.barlowCondensed(
                                  color: AppColors.textMuted,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.8,
                                ),
                              ),
                              Text(
                                '${user.dailyXP} / ${user.dailyXPCap}',
                                style: GoogleFonts.barlowCondensed(
                                  color: AppColors.accent,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 7),
                          Container(
                            height: 5,
                            decoration: BoxDecoration(
                              color: AppColors.border,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            alignment: Alignment.centerLeft,
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                return Container(
                                  width: constraints.maxWidth *
                                      user.dailyProgress.clamp(0.0, 1.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF006064),
                                        AppColors.accent,
                                        Color(0xFF80DEEA)
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${state.completedTodayCount} / ${state.totalDailyCount} TASKS DONE',
                            style: GoogleFonts.barlowCondensed(
                              color: AppColors.textMuted,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.8,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // 4. STAT GRID (4 Columns)
                    Row(
                      children: [
                        _buildStatBox('🔥', '${user.streakDays}', 'STREAK',
                            AppColors.warning),
                        const SizedBox(width: 8),
                        _buildStatBox('🎯', '${user.betPoints}', 'BET PTS',
                            AppColors.secondary),
                        const SizedBox(width: 8),
                        _buildStatBox(
                            '🏆', '#${user.rank}', 'RANK', AppColors.accent),
                        const SizedBox(width: 8),
                        _buildStatBox('🛡️', '${user.corruptionPercent}%',
                            'CORRUPT', AppColors.success),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // 5. OBJECTIVE CARD
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.warning.withOpacity(0.15),
                              border: Border.all(
                                  color: AppColors.warning.withOpacity(0.35)),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Center(
                                child:
                                    Text('🎯', style: TextStyle(fontSize: 22))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'MAIN OBJECTIVE',
                                  style: GoogleFonts.barlowCondensed(
                                    color: AppColors.textMuted,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 2,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  user.mainObjective.toUpperCase(),
                                  style: GoogleFonts.barlowCondensed(
                                    color: AppColors.textPrimary,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '"${user.emotionalReason}"',
                                  style: GoogleFonts.spaceGrotesk(
                                    color: AppColors.warning,
                                    fontSize: 11,
                                    fontStyle: FontStyle.italic,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // 6. URGENT BAR
                    if (state.urgentTasks.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.06),
                          border: Border.all(
                              color: AppColors.secondary.withOpacity(0.4)),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Row(
                          children: [
                            const Text('⚠️', style: TextStyle(fontSize: 20)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'URGENT',
                                    style: GoogleFonts.barlowCondensed(
                                      color: AppColors.secondary,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    state.urgentTasks.first.title,
                                    style: GoogleFonts.barlowCondensed(
                                      color: AppColors.textPrimary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.secondary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'DO NOW',
                                style: GoogleFonts.barlowCondensed(
                                  color: Colors.black,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // 7. TASK TABS
                    Row(
                      children: [
                        _buildTab('DAILY', !_showWeekly,
                            () => setState(() => _showWeekly = false)),
                        const SizedBox(width: 6),
                        _buildTab('WEEKLY', _showWeekly,
                            () => setState(() => _showWeekly = true)),
                        const Spacer(),
                        Text(
                          '${state.completedTodayCount}/${state.totalDailyCount} DONE',
                          style: GoogleFonts.barlowCondensed(
                            color: AppColors.textMuted,
                            fontSize: 10,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // 8. TASK LIST
                    ...tasks.map((t) =>
                        _buildTaskItem(t, () => state.completeTask(t.id))),

                    const SizedBox(height: 10),

                    // 9. BREATHING CARD
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          AnimatedBuilder(
                            animation: _breathAnim,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _breathActive ? _breathAnim.value : 1.0,
                                child: Container(
                                  width: 46,
                                  height: 46,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.accent.withOpacity(0.12),
                                    border: Border.all(
                                        color:
                                            AppColors.accent.withOpacity(0.35)),
                                    boxShadow: _breathActive
                                        ? [
                                            BoxShadow(
                                                color: AppColors.accent
                                                    .withOpacity(0.25),
                                                blurRadius: 16)
                                          ]
                                        : [],
                                  ),
                                  child: Opacity(
                                    opacity: _breathActive
                                        ? (_breathAnim.value - 0.5)
                                            .clamp(0.4, 1.0)
                                        : 1.0,
                                    child: const Center(
                                        child: Text('🌬️',
                                            style: TextStyle(fontSize: 20))),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Breathing Reset',
                                  style: GoogleFonts.barlowCondensed(
                                    color: AppColors.textPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  _breathActive
                                      ? 'Breathe in... breathe out...'
                                      : '4-7-8 Focus Technique',
                                  style: GoogleFonts.spaceGrotesk(
                                    color: AppColors.textMuted,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: _toggleBreath,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 5),
                              decoration: BoxDecoration(
                                color: _breathActive
                                    ? AppColors.accent.withOpacity(0.12)
                                    : AppColors.surfaceElevated,
                                border: Border.all(
                                    color: _breathActive
                                        ? AppColors.accent.withOpacity(0.35)
                                        : AppColors.border),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _breathActive ? 'STOP' : 'START',
                                style: GoogleFonts.barlowCondensed(
                                  color: _breathActive
                                      ? AppColors.accent
                                      : AppColors.textSecondary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String icon, String val, String lbl, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: color.withOpacity(0.2)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 17)),
            const SizedBox(height: 3),
            Text(
              val,
              style: GoogleFonts.orbitron(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              lbl,
              style: GoogleFonts.barlowCondensed(
                color: AppColors.textMuted,
                fontSize: 8,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.warning.withOpacity(0.15)
              : Colors.transparent,
          border: Border.all(
              color: isActive
                  ? AppColors.warning.withOpacity(0.35)
                  : AppColors.border),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Text(
          label,
          style: GoogleFonts.barlowCondensed(
            color: isActive ? AppColors.warning : AppColors.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _buildTaskItem(TaskModel task, VoidCallback onComplete) {
    final bool isDone = task.isCompleted;
    final bool isUrgent = task.isUrgent && !isDone;

    return GestureDetector(
      onTap: isDone ? null : onComplete,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(
            color: isUrgent
                ? AppColors.secondary.withOpacity(0.35)
                : AppColors.border,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Opacity(
          opacity: isDone ? 0.45 : 1.0,
          child: Row(
            children: [
              if (isUrgent)
                Container(
                  width: 3,
                  height: 40,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: isDone
                      ? AppColors.success.withOpacity(0.1)
                      : AppColors.surfaceElevated,
                  border: Border.all(
                    color: isDone
                        ? AppColors.success.withOpacity(0.3)
                        : AppColors.border,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: isDone
                      ? const Text('✅', style: TextStyle(fontSize: 19))
                      : Text(task.categoryIcon,
                          style: const TextStyle(fontSize: 19)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isUrgent)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1),
                        margin: const EdgeInsets.only(bottom: 3),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.12),
                          border: Border.all(
                              color: AppColors.secondary.withOpacity(0.25)),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          'URGENT',
                          style: GoogleFonts.barlowCondensed(
                            color: AppColors.secondary,
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    Text(
                      task.title,
                      style: GoogleFonts.barlowCondensed(
                        color: isDone
                            ? AppColors.textMuted
                            : AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        decoration: isDone ? TextDecoration.lineThrough : null,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      task.description,
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '+${task.xpReward}',
                    style: GoogleFonts.orbitron(
                      color: isDone ? AppColors.textMuted : AppColors.secondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    'XP',
                    style: GoogleFonts.barlowCondensed(
                      color: AppColors.textMuted,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
