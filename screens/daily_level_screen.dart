// lib/screens/daily_level_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../models/task_model.dart';

class DailyLevelScreen extends StatelessWidget {
  const DailyLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final user = state.user;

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
              // ── 1. TODAY'S PROGRESS RING ──
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.accent.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.accent.withOpacity(0.07),
                        blurRadius: 30)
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
                            AppColors.accent.withOpacity(0.7),
                            Colors.transparent
                          ],
                        ),
                      ),
                    ),
                    Text(
                      "TODAY'S PROGRESS",
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.textMuted,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: 170,
                      height: 170,
                      child: CircularPercentIndicator(
                        radius: 85,
                        lineWidth: 12,
                        percent: user.dailyProgress.clamp(0.0, 1.0),
                        backgroundColor: Colors.white.withOpacity(0.07),
                        linearGradient: const LinearGradient(
                          colors: [Color(0xFF006064), AppColors.accent],
                        ),
                        circularStrokeCap: CircularStrokeCap.round,
                        center: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${(user.dailyProgress * 100).toInt()}%',
                              style: GoogleFonts.orbitron(
                                color: AppColors.accent,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              'COMPLETE',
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
                    const SizedBox(height: 12),
                    Text(
                      '${state.completedTodayCount} / ${state.totalDailyCount} Tasks',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '"Stay focused. Every task brings you closer."',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // ── 2. MINI STATS ──
              Row(
                children: [
                  _buildStatBox(
                      '⚡', '${user.dailyXP}', 'TODAY XP', AppColors.accent),
                  const SizedBox(width: 8),
                  _buildStatBox(
                      '🔥', '${user.streakDays}', 'STREAK', AppColors.warning),
                  const SizedBox(width: 8),
                  _buildStatBox('🎯', '${user.dailyXPCap}', 'XP CAP',
                      AppColors.secondary),
                ],
              ),
              const SizedBox(height: 12),

              // ── 3. STREAK BONUS ──
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.warning.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: AppColors.warning.withOpacity(0.35)),
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.warning.withOpacity(0.2),
                              blurRadius: 18)
                        ],
                      ),
                      child: const Center(
                          child: Text('🔥', style: TextStyle(fontSize: 26))),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('DAILY STREAK BONUS',
                              style: GoogleFonts.barlowCondensed(
                                  color: AppColors.warning,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.5)),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text('${user.streakDays}',
                                  style: GoogleFonts.orbitron(
                                      color: AppColors.warning,
                                      fontSize: 32,
                                      fontWeight: FontWeight.w900)),
                              const SizedBox(width: 6),
                              Text('DAYS',
                                  style: GoogleFonts.barlowCondensed(
                                      color: AppColors.warning.withOpacity(0.6),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                          Text(
                              '+${user.streakDays * 5} bonus XP from streak today',
                              style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.textSecondary,
                                  fontSize: 11)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // ── 4. COMPLETION REWARD ──
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Center(
                          child: Text('🔒', style: TextStyle(fontSize: 22))),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('COMPLETION REWARD',
                              style: GoogleFonts.barlowCondensed(
                                  color: AppColors.textMuted,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.5)),
                          const SizedBox(height: 3),
                          Text('Daily Completion Chest',
                              style: GoogleFonts.barlowCondensed(
                                  color: AppColors.textSecondary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700)),
                          Text('Complete all tasks to unlock.',
                              style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.textMuted, fontSize: 11)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ── 5. TODAY'S TASKS ──
              Text(
                "TODAY'S TASKS",
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 10),
              ...state.dailyTasks.map(
                  (t) => _buildTaskItem(t, () => state.completeTask(t.id))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatBox(String icon, String val, String lbl, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: color.withOpacity(0.2)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 17)),
            const SizedBox(height: 4),
            Text(val,
                style: GoogleFonts.orbitron(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    height: 1)),
            const SizedBox(height: 2),
            Text(lbl,
                style: GoogleFonts.barlowCondensed(
                    color: AppColors.textMuted,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2)),
          ],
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
                  : AppColors.border),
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
                      borderRadius: BorderRadius.circular(2)),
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
                          : AppColors.border),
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
                            borderRadius: BorderRadius.circular(3)),
                        child: Text('URGENT',
                            style: GoogleFonts.barlowCondensed(
                                color: AppColors.secondary,
                                fontSize: 8,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5)),
                      ),
                    Text(
                      task.title,
                      style: GoogleFonts.barlowCondensed(
                          color: isDone
                              ? AppColors.textMuted
                              : AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          decoration:
                              isDone ? TextDecoration.lineThrough : null),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(task.description,
                        style: GoogleFonts.spaceGrotesk(
                            color: AppColors.textMuted, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('+${task.xpReward}',
                      style: GoogleFonts.orbitron(
                          color: isDone
                              ? AppColors.textMuted
                              : AppColors.secondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w900)),
                  Text('XP',
                      style: GoogleFonts.barlowCondensed(
                          color: AppColors.textMuted,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
