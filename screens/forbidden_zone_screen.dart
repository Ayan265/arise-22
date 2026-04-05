// lib/screens/forbidden_zone_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

class ForbiddenZoneScreen extends StatelessWidget {
  const ForbiddenZoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final user = state.user;

    final corruptionColor = user.isCorrupted
        ? AppColors.danger
        : user.isDangerZone
            ? AppColors.warning
            : AppColors.success;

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
              // ── 1. HEADER ──
              Column(
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [AppColors.danger, AppColors.warning],
                    ).createShader(bounds),
                    child: Text(
                      'THE FORBIDDEN ZONE',
                      style: GoogleFonts.orbitron(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Resist temptations that hinder your ascent.\nEach failure increases corruption.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.textMuted,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // ── 2. CORRUPTION RING ──
              Column(
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: CircularPercentIndicator(
                      radius: 75,
                      lineWidth: 11,
                      percent: (user.corruptionPercent / 100).clamp(0.0, 1.0),
                      backgroundColor: Colors.white.withOpacity(0.06),
                      linearGradient: LinearGradient(
                        colors: [
                          corruptionColor.withOpacity(0.4),
                          corruptionColor,
                        ],
                      ),
                      circularStrokeCap: CircularStrokeCap.round,
                      center: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${user.corruptionPercent}%',
                            style: GoogleFonts.orbitron(
                              color: corruptionColor,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            'CORRUPTION',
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
                  const SizedBox(height: 14),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: corruptionColor.withOpacity(0.1),
                      border:
                          Border.all(color: corruptionColor.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      user.isCorrupted
                          ? '💀 CRITICAL — STREAK RESET'
                          : user.isDangerZone
                              ? '⚠️ WARNING — SLIPPING'
                              : '🛡️ CLEAN — STAY DISCIPLINED',
                      style: GoogleFonts.barlowCondensed(
                        color: corruptionColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ── 3. AI ANTAGONIST ──
              Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.danger.withOpacity(0.12),
                  border: Border.all(color: AppColors.danger.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('🤖', style: TextStyle(fontSize: 22)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI ANTAGONIST',
                            style: GoogleFonts.barlowCondensed(
                              color: AppColors.danger,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user.isCorrupted
                                ? '"Look at you. Pathetic. While you were wasting time, she\'s planning her wedding. Keep going and see how that ends."'
                                : '"You\'re starting to slip. Every weak moment costs you a piece of your dream."',
                            style: GoogleFonts.spaceGrotesk(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── 4. TWO PANELS (EDICTS & CONSEQUENCES) ──
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Panel 1: Edicts
                  Expanded(
                    child: _PanelBox(
                      title: 'CORRUPTED EDICTS',
                      child: Column(
                        children: user.forbiddenHabits
                            .map((habit) => _ForbiddenItem(
                                  name: habit,
                                  onFail: () => _showFailSimulation(
                                      context, state, habit),
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Panel 2: Consequences
                  const Expanded(
                    child: _PanelBox(
                      title: 'CONSEQUENCES',
                      child: Column(
                        children: [
                          _ConsequenceItem(
                              tag: '>25%',
                              tagColor: Color(0xFFFFAB00),
                              text: '−10% XP from all sources'),
                          _ConsequenceItem(
                              tag: '>50%',
                              tagColor: AppColors.warning,
                              text: 'Daily Streak is halted'),
                          _ConsequenceItem(
                              tag: '>75%',
                              tagColor: AppColors.danger,
                              text: 'Random task lost each day'),
                          _ConsequenceItem(
                              tag: '100%',
                              tagColor: AppColors.danger,
                              text: 'CRITICAL — streak reset to 0'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // ── 5. PATH TO REDEMPTION ──
              _PanelBox(
                title: 'PATH TO REDEMPTION',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Corruption decays slowly. Accelerate by demonstrating discipline:',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const _RedemptionItem(
                      color: AppColors.accent,
                      text: 'Complete all daily tasks for 3 consecutive days',
                      reward: '−15% Corruption',
                    ),
                    const _RedemptionItem(
                      color: AppColors.success,
                      text: 'Avoid the Forbidden Zone for a full week',
                      reward: '−25% Corruption',
                    ),
                    const _RedemptionItem(
                      color: AppColors.warning,
                      text: 'Complete a Hard Task 5 days in a row',
                      reward: '−10% Corruption',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // ── 6. SIM BUTTONS ──
              Row(
                children: [
                  Expanded(
                    child: _SimButton(
                      icon: '🏆',
                      label: 'WIN SIMULATION',
                      sub: 'See your life if you WIN',
                      color: AppColors.secondary,
                      onTap: () => _showWinSimulation(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _SimButton(
                      icon: '💀',
                      label: 'FAIL SIMULATION',
                      sub: 'See your life if you QUIT',
                      color: AppColors.danger,
                      onTap: () => _showFailSimulation(context, state, null),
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

  void _showFailSimulation(
      BuildContext context, AppState state, String? habit) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => _FailSimulationDialog(
        habit: habit,
        onConfirm: () {
          if (habit != null) state.triggerForbiddenZone(habit);
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showWinSimulation(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => const _WinSimulationDialog(),
    );
  }
}

// ─── Local Widgets ──────────────────────────────────────────────────────────

class _PanelBox extends StatelessWidget {
  final String title;
  final Widget child;

  const _PanelBox({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.barlowCondensed(
              color: AppColors.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.8,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _ForbiddenItem extends StatelessWidget {
  final String name;
  final VoidCallback onFail;

  const _ForbiddenItem({required this.name, required this.onFail});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: AppColors.danger,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: AppColors.danger.withOpacity(0.5), blurRadius: 6),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.textPrimary,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          GestureDetector(
            onTap: onFail,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.danger.withOpacity(0.12),
                border: Border.all(color: AppColors.danger.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'FAIL',
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.danger,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConsequenceItem extends StatelessWidget {
  final String tag;
  final Color tagColor;
  final String text;

  const _ConsequenceItem({
    required this.tag,
    required this.tagColor,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              color: tagColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(
              tag,
              style: GoogleFonts.barlowCondensed(
                color: tagColor,
                fontSize: 9,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.textSecondary,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RedemptionItem extends StatelessWidget {
  final Color color;
  final String text;
  final String reward;

  const _RedemptionItem({
    required this.color,
    required this.text,
    required this.reward,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: GoogleFonts.spaceGrotesk(
                    color: AppColors.textPrimary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  reward,
                  style: GoogleFonts.barlowCondensed(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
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

class _SimButton extends StatelessWidget {
  final String icon;
  final String label;
  final String sub;
  final Color color;
  final VoidCallback onTap;

  const _SimButton({
    required this.icon,
    required this.label,
    required this.sub,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.07),
          border: Border.all(color: color.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 26)),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.barlowCondensed(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              sub,
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.textMuted,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Modals ─────────────────────────────────────────────────────────────────

class _FailSimulationDialog extends StatelessWidget {
  final String? habit;
  final VoidCallback onConfirm;

  const _FailSimulationDialog({this.habit, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.danger, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '💀 REALITY CHECK',
              style: GoogleFonts.orbitron(
                color: AppColors.danger,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (habit != null) ...[
              const SizedBox(height: 8),
              Text(
                'You triggered: "$habit"',
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Text(
              'You lost your main objective. She didn\'t wait. She married someone stronger — someone who didn\'t quit. This is the cost of weakness.',
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.textSecondary,
                fontSize: 13,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.danger.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '−50 XP  •  Streak Reset  •  Corruption +15%',
                textAlign: TextAlign.center,
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.danger,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Text(
                      'I WAS STRONG',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: onConfirm,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.danger.withValues(alpha: 0.12),
                      border: Border.all(
                          color: AppColors.danger.withValues(alpha: 0.3)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'ADMIT IT',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.danger,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _WinSimulationDialog extends StatelessWidget {
  const _WinSimulationDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.secondary, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '🏆 YOUR FUTURE',
              style: GoogleFonts.orbitron(
                color: AppColors.secondary,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '1 YEAR FROM NOW...',
              style: GoogleFonts.barlowCondensed(
                color: AppColors.textMuted,
                fontSize: 11,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'You kept going when nobody believed in you.',
              style: GoogleFonts.barlowCondensed(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'The money is there. The career is built. She\'s there — looking at you like the person she always knew you could be. And you are.',
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.textSecondary,
                fontSize: 13,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'This is possible. But only if you don\'t quit TODAY.',
                textAlign: TextAlign.center,
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.success,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.12),
                      border: Border.all(
                          color: AppColors.secondary.withValues(alpha: 0.35)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'I WILL WIN THIS',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.secondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
