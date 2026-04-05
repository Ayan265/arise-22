// lib/widgets/level_bar_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../theme/app_theme.dart';
import '../models/user_model.dart';

class LevelBarWidget extends StatelessWidget {
  final UserModel user;
  final bool compact;

  const LevelBarWidget({super.key, required this.user, this.compact = false});

  Color get _tierColor {
    switch (user.tierName) {
      case 'BRONZE':
        return AppColors.tierBronze;
      case 'SILVER':
        return AppColors.tierSilver;
      case 'GOLD':
        return AppColors.tierGold;
      case 'PLATINUM':
        return AppColors.tierPlatinum;
      case 'DIAMOND':
        return AppColors.tierDiamond;
      case 'LEGEND':
        return AppColors.tierLegend;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (compact) return _buildCompact();
    return _buildFull();
  }

  Widget _buildFull() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.surface,
            _tierColor.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _tierColor.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: _tierColor.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 2,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Level badge
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [_tierColor.withOpacity(0.3), Colors.transparent],
                  ),
                  border: Border.all(color: _tierColor, width: 2),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'LVL',
                        style: GoogleFonts.rajdhani(
                          color: _tierColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        '${user.level}',
                        style: GoogleFonts.rajdhani(
                          color: _tierColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          user.name,
                          style: GoogleFonts.rajdhani(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: _tierColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(6),
                            border:
                                Border.all(color: _tierColor.withOpacity(0.5)),
                          ),
                          child: Text(
                            user.tierName,
                            style: GoogleFonts.rajdhani(
                              color: _tierColor,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.mainObjective,
                      style: GoogleFonts.exo2(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Total XP
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${user.totalXP} XP',
                    style: GoogleFonts.rajdhani(
                      color: AppColors.secondary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'TOTAL',
                    style: GoogleFonts.rajdhani(
                      color: AppColors.textMuted,
                      fontSize: 10,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // XP progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'PROGRESS TO LEVEL ${user.level + 1}',
                    style: GoogleFonts.rajdhani(
                      color: AppColors.textMuted,
                      fontSize: 11,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Text(
                    '${user.xpInCurrentLevel} / ${user.xpForNextLevel} XP',
                    style: GoogleFonts.rajdhani(
                      color: _tierColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearPercentIndicator(
                percent: user.levelProgress.clamp(0.0, 1.0),
                lineHeight: 10,
                backgroundColor: AppColors.border,
                progressColor: _tierColor,
                barRadius: const Radius.circular(6),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompact() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: _tierColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _tierColor.withOpacity(0.4)),
          ),
          child: Text(
            'LVL ${user.level}',
            style: GoogleFonts.rajdhani(
              color: _tierColor,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: LinearPercentIndicator(
            percent: user.levelProgress.clamp(0.0, 1.0),
            lineHeight: 6,
            backgroundColor: AppColors.border,
            progressColor: _tierColor,
            barRadius: const Radius.circular(4),
            padding: EdgeInsets.zero,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '${user.totalXP} XP',
          style: GoogleFonts.rajdhani(
            color: AppColors.secondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
