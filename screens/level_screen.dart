// lib/screens/level_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

class LevelScreen extends StatelessWidget {
  const LevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppState>().user;

    // ── Dynamic XP Logic ──
    final int dailyXP = user.dailyXP;
    final int weeklyXP = (user.xpInCurrentLevel - dailyXP).clamp(0, 999999);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── 1. LEVEL HERO SECTION ──
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'LEVEL PROGRESS',
                    style: GoogleFonts.barlowCondensed(
                      color: AppColors.textMuted,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    '${user.level}',
                    style: GoogleFonts.orbitron(
                      color: AppColors.secondary,
                      fontSize: 90,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                      shadows: [
                        Shadow(
                          color: AppColors.secondary.withOpacity(0.4),
                          blurRadius: 40,
                        )
                      ],
                    ),
                  ),
                  Text(
                    '${user.tierName} TIER',
                    style: GoogleFonts.barlowCondensed(
                      color: AppColors.secondary.withOpacity(0.6),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Circular Ring
                  Container(
                    width: 160,
                    height: 160,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: CircularPercentIndicator(
                      radius: 80,
                      lineWidth: 10,
                      percent: user.levelProgress.clamp(0.0, 1.0),
                      backgroundColor: Colors.white.withOpacity(0.07),
                      linearGradient: const LinearGradient(
                        colors: [Color(0xFFB8860B), AppColors.secondary],
                      ),
                      circularStrokeCap: CircularStrokeCap.round,
                      center: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${(user.levelProgress * 100).toInt()}%',
                            style: GoogleFonts.orbitron(
                              color: AppColors.secondary,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            'TO LVL ${user.level + 1}',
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
                  ),
                  const SizedBox(height: 16),

                  // XP Pill
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.12),
                      border: Border.all(
                          color: AppColors.secondary.withOpacity(0.35)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${user.xpInCurrentLevel} / ${user.xpForNextLevel} XP',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.secondary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ── 2. XP BREAKDOWN ──
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'XP BREAKDOWN',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.textMuted,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _XpRow(
                        label: 'From Daily Tasks',
                        amount: '+$dailyXP XP',
                        barColor: AppColors.warning),
                    _XpRow(
                        label: 'From Weekly Goals',
                        amount: '+$weeklyXP XP',
                        barColor: AppColors.accent),
                    const _XpRow(
                        label: 'Streak Bonus',
                        amount: '+80 XP',
                        barColor: AppColors.success),
                    const _XpRow(
                        label: 'Bet Wins',
                        amount: '+120 XP',
                        barColor: AppColors.secondary),
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      padding: const EdgeInsets.only(top: 12),
                      decoration: const BoxDecoration(
                        border:
                            Border(top: BorderSide(color: AppColors.border)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'TOTAL THIS LEVEL',
                            style: GoogleFonts.barlowCondensed(
                              color: AppColors.textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                          Text(
                            '${user.xpInCurrentLevel} XP',
                            style: GoogleFonts.orbitron(
                              color: AppColors.secondary,
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // ── 3. TIER PROGRESSION ──
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TIER PROGRESSION',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.textMuted,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          _TierNode(
                              label: 'REC', icon: '✓', state: _TierState.done),
                          _TierLine(state: _TierState.done),
                          _TierNode(
                              label: 'BRZ',
                              icon: '★',
                              state: _TierState.current),
                          _TierLine(state: _TierState.locked),
                          _TierNode(
                              label: 'SLV',
                              icon: '🔒',
                              state: _TierState.locked),
                          _TierLine(state: _TierState.locked),
                          _TierNode(
                              label: 'GLD',
                              icon: '🔒',
                              state: _TierState.locked),
                          _TierLine(state: _TierState.locked),
                          _TierNode(
                              label: 'PLT',
                              icon: '🔒',
                              state: _TierState.locked),
                          _TierLine(state: _TierState.locked),
                          _TierNode(
                              label: 'DIA',
                              icon: '🔒',
                              state: _TierState.locked),
                          _TierLine(state: _TierState.locked),
                          _TierNode(
                              label: 'LEG',
                              icon: '🔒',
                              state: _TierState.locked),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── 4. UPCOMING REWARDS ──
              Text(
                'UPCOMING REWARDS',
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 8),
              const _RewardCard(
                level: 8,
                title: 'New Avatar Border',
                desc: 'Glowing gold frame for your profile',
                icon: '🖼️',
                isLocked: false,
              ),
              const _RewardCard(
                level: 9,
                title: 'Weekly Challenge Access',
                desc: '2× XP bonus challenges unlocked',
                icon: '🔒',
                isLocked: true,
              ),
              const _RewardCard(
                level: 12,
                title: 'Hike Bet Multiplier',
                desc: 'Bet points earn 1.5× from here',
                icon: '🔒',
                isLocked: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Local Widgets ──────────────────────────────────────────────────────────

class _XpRow extends StatelessWidget {
  final String label;
  final String amount;
  final Color barColor;

  const _XpRow({
    required this.label,
    required this.amount,
    required this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 16,
            decoration: BoxDecoration(
              color: barColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
          Text(
            amount,
            style: GoogleFonts.barlowCondensed(
              color: barColor,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

enum _TierState { done, current, locked }

class _TierNode extends StatelessWidget {
  final String label;
  final String icon;
  final _TierState state;

  const _TierNode({
    required this.label,
    required this.icon,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color borderColor;
    Color iconColor;
    Color labelColor;
    double size = 26.0;
    List<BoxShadow>? shadows;

    switch (state) {
      case _TierState.done:
        bgColor = AppColors.secondary.withOpacity(0.15);
        borderColor = AppColors.secondary.withOpacity(0.5);
        iconColor = AppColors.secondary;
        labelColor = AppColors.textMuted;
        break;
      case _TierState.current:
        bgColor = AppColors.secondary.withOpacity(0.2);
        borderColor = AppColors.secondary;
        iconColor = AppColors.secondary;
        labelColor = AppColors.secondary;
        size = 30.0;
        shadows = [
          BoxShadow(color: AppColors.secondary.withOpacity(0.4), blurRadius: 12)
        ];
        break;
      case _TierState.locked:
        bgColor = AppColors.surfaceElevated;
        borderColor = AppColors.border;
        iconColor = AppColors.textMuted;
        labelColor = AppColors.textMuted;
        break;
    }

    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor, width: 1.5),
            boxShadow: shadows,
          ),
          child: Center(
            child: Text(
              icon,
              style: TextStyle(color: iconColor, fontSize: 10),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.barlowCondensed(
            color: labelColor,
            fontSize: 8,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}

class _TierLine extends StatelessWidget {
  final _TierState state;

  const _TierLine({required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 2,
      margin: const EdgeInsets.only(bottom: 14), // offset to align with circles
      color: state == _TierState.done
          ? AppColors.secondary.withOpacity(0.3)
          : AppColors.border,
    );
  }
}

class _RewardCard extends StatelessWidget {
  final int level;
  final String title;
  final String desc;
  final String icon;
  final bool isLocked;

  const _RewardCard({
    required this.level,
    required this.title,
    required this.desc,
    required this.icon,
    required this.isLocked,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor =
        isLocked ? AppColors.border : AppColors.secondary.withOpacity(0.3);
    final iconBgColor = isLocked
        ? AppColors.surfaceElevated
        : AppColors.secondary.withOpacity(0.12);
    final iconBorderColor =
        isLocked ? AppColors.border : AppColors.secondary.withOpacity(0.35);
    final lvlBgColor = isLocked
        ? AppColors.surfaceElevated
        : AppColors.secondary.withOpacity(0.12);
    final lvlTextColor = isLocked ? AppColors.textMuted : AppColors.secondary;
    final titleColor =
        isLocked ? AppColors.textSecondary : AppColors.textPrimary;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: iconBgColor,
              border: Border.all(color: iconBorderColor),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  margin: const EdgeInsets.only(bottom: 3),
                  decoration: BoxDecoration(
                    color: lvlBgColor,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    'LVL $level',
                    style: GoogleFonts.barlowCondensed(
                      color: lvlTextColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                Text(
                  title,
                  style: GoogleFonts.barlowCondensed(
                    color: titleColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  desc,
                  style: GoogleFonts.spaceGrotesk(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
