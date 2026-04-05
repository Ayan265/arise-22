// lib/widgets/streak_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/user_model.dart';

class StreakWidget extends StatelessWidget {
  final UserModel user;

  const StreakWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCard(
          label: 'STREAK',
          value: '${user.streakDays}',
          unit: 'DAYS',
          icon: '🔥',
          color: AppColors.primary,
        ),
        const SizedBox(width: 10),
        _StatCard(
          label: 'BET PTS',
          value: '${user.betPoints}',
          unit: 'PTS',
          icon: '🎯',
          color: AppColors.secondary,
        ),
        const SizedBox(width: 10),
        _StatCard(
          label: 'RANK',
          value: '#${user.rank}',
          unit: 'GLOBAL',
          icon: '🏆',
          color: AppColors.accent,
        ),
        const SizedBox(width: 10),
        _CorruptionCard(user: user),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final String icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.rajdhani(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.rajdhani(
                color: AppColors.textMuted,
                fontSize: 9,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CorruptionCard extends StatelessWidget {
  final UserModel user;

  const _CorruptionCard({required this.user});

  Color get _color {
    if (user.corruptionPercent > 70) return AppColors.danger;
    if (user.corruptionPercent > 40) return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _color.withOpacity(0.35)),
          boxShadow: user.isCorrupted
              ? [
                  BoxShadow(
                    color: AppColors.danger.withOpacity(0.2),
                    blurRadius: 8,
                  )
                ]
              : null,
        ),
        child: Column(
          children: [
            Text(
              user.isCorrupted
                  ? '💀'
                  : user.isDangerZone
                      ? '⚠️'
                      : '🛡️',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 4),
            Text(
              '${user.corruptionPercent}%',
              style: GoogleFonts.rajdhani(
                color: _color,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              'CORRUPT',
              style: GoogleFonts.rajdhani(
                color: AppColors.textMuted,
                fontSize: 9,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
