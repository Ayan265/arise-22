// lib/screens/leaderboard_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final user = state.user;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        toolbarHeight: 0, // Hide standard app bar space
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textMuted,
          indicatorColor: AppColors.primary,
          indicatorSize: TabBarIndicatorSize.label,
          dividerColor: AppColors.border,
          labelStyle: GoogleFonts.barlowCondensed(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
          tabs: const [
            Tab(text: 'GLOBAL RANKS'),
            Tab(text: 'HIKE BETS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── Global Rankings ──────────────────────
          _GlobalTab(
            entries: demoLeaderboard,
            currentUserId: user.name,
          ),
          // ── Bet Arena ───────────────────────────
          _BetArenaTab(user: user, onBet: state.addBetPoints),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// ── GLOBAL RANKS TAB ──
// ════════════════════════════════════════════════════════════════════════════

class _GlobalTab extends StatelessWidget {
  final List<LeaderEntry> entries;
  final String currentUserId;

  const _GlobalTab({
    required this.entries,
    required this.currentUserId,
  });

  Color _getTierColor(String tier) {
    switch (tier) {
      case 'DIAMOND':
        return AppColors.tierDiamond;
      case 'PLATINUM':
        return AppColors.tierPlatinum;
      case 'GOLD':
        return AppColors.tierGold;
      case 'SILVER':
        return AppColors.tierSilver;
      case 'BRONZE':
        return AppColors.tierBronze;
      default:
        return AppColors.warning; // Recruit / default
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Column(
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppColors.secondary, AppColors.warning],
                ).createShader(bounds),
                child: Text(
                  'GLOBAL RANKINGS',
                  style: GoogleFonts.orbitron(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'See how you stack up against others on their journey.',
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Podium
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.secondary.withOpacity(0.2)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondary.withOpacity(0.05),
                  blurRadius: 30,
                )
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _PodiumCol(
                  entry: entries[1], // 2nd Place
                  height: 72,
                  crown: '🥈',
                  color: const Color(0xFFC0C0C0),
                  avatarSize: 40,
                ),
                const SizedBox(width: 8),
                _PodiumCol(
                  entry: entries[0], // 1st Place
                  height: 100,
                  crown: '🥇',
                  color: AppColors.secondary,
                  avatarSize: 50,
                  isFirst: true,
                ),
                const SizedBox(width: 8),
                _PodiumCol(
                  entry: entries[2], // 3rd Place
                  height: 52,
                  crown: '🥉',
                  color: const Color(0xFFCD7F32),
                  avatarSize: 38,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Table
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                // Table Header
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      SizedBox(
                          width: 28, child: Text('#', style: _headStyle())),
                      const SizedBox(width: 34),
                      Expanded(child: Text('PLAYER', style: _headStyle())),
                      Text('LEVEL', style: _headStyle()),
                    ],
                  ),
                ),
                const Divider(color: AppColors.border, height: 1),

                // Table Rows
                ...entries.skip(3).take(3).map(
                    (e) => _TableRow(entry: e, color: _getTierColor(e.tier))),

                // Ellipsis separator
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: AppColors.border)),
                  ),
                  child: Center(
                    child: Text(
                      '· · · 35 more · · ·',
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.textMuted,
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),

                // Current User (You)
                const _TableRow(
                  entry: LeaderEntry(
                      name: 'ARYAN',
                      level: 7,
                      xp: 3250,
                      streak: 14,
                      tier: 'RECRUIT',
                      rank: 42),
                  color: AppColors.warning,
                  isMe: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  TextStyle _headStyle() => GoogleFonts.barlowCondensed(
        color: AppColors.textMuted,
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
      );
}

class _PodiumCol extends StatelessWidget {
  final LeaderEntry entry;
  final double height;
  final String crown;
  final Color color;
  final double avatarSize;
  final bool isFirst;

  const _PodiumCol({
    required this.entry,
    required this.height,
    required this.crown,
    required this.color,
    required this.avatarSize,
    this.isFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(crown, style: TextStyle(fontSize: isFirst ? 28 : 20)),
          const SizedBox(height: 4),
          Container(
            width: avatarSize,
            height: avatarSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
              border: Border.all(color: color, width: 2),
              boxShadow: isFirst
                  ? [BoxShadow(color: color.withOpacity(0.3), blurRadius: 16)]
                  : null,
            ),
            child: Center(
              child: Text(
                entry.name[0],
                style: GoogleFonts.orbitron(
                  color: color,
                  fontSize: isFirst ? 18 : 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            entry.name,
            style: GoogleFonts.barlowCondensed(
              color: AppColors.textPrimary,
              fontSize: isFirst ? 13 : 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'LVL ${entry.level}',
            style: GoogleFonts.barlowCondensed(
              color: AppColors.textMuted,
              fontSize: 9,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: height,
            width: double.infinity,
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              border: Border.all(color: color.withOpacity(0.3)),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(8)),
            ),
            child: Center(
              child: Text(
                '#${entry.rank}',
                style: GoogleFonts.orbitron(
                  color: color,
                  fontSize: isFirst ? 20 : 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  final LeaderEntry entry;
  final Color color;
  final bool isMe;

  const _TableRow({
    required this.entry,
    required this.color,
    this.isMe = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
        color: isMe ? AppColors.warning.withOpacity(0.06) : Colors.transparent,
        border: Border(
          bottom:
              BorderSide(color: isMe ? Colors.transparent : AppColors.border),
          left: isMe
              ? const BorderSide(color: AppColors.warning, width: 3)
              : BorderSide.none,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '#${entry.rank}',
              style: GoogleFonts.orbitron(
                color: isMe
                    ? AppColors.warning
                    : (entry.rank <= 6
                        ? AppColors.secondary
                        : AppColors.textMuted),
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Container(
            width: 34,
            height: 34,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
              border: Border.all(color: color.withOpacity(0.4)),
            ),
            child: Center(
              child: Text(
                entry.name[0],
                style: GoogleFonts.orbitron(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      entry.name,
                      style: GoogleFonts.barlowCondensed(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (isMe)
                      Container(
                        margin: const EdgeInsets.only(left: 6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          'YOU',
                          style: GoogleFonts.barlowCondensed(
                            color: AppColors.warning,
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                  ],
                ),
                Text(
                  '${entry.tier} • 🔥 ${entry.streak}d',
                  style: GoogleFonts.barlowCondensed(
                    color: AppColors.textMuted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'LVL ${entry.level}',
                style: GoogleFonts.barlowCondensed(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${(entry.xp / 1000).toStringAsFixed(1)}K XP',
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.textMuted,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// ── HIKE BETS TAB ──
// ════════════════════════════════════════════════════════════════════════════

class _BetArenaTab extends StatefulWidget {
  final dynamic user;
  final Function(int) onBet;

  const _BetArenaTab({required this.user, required this.onBet});

  @override
  State<_BetArenaTab> createState() => _BetArenaTabState();
}

class _BetArenaTabState extends State<_BetArenaTab> {
  // Countdown Timer logic
  int _secondsLeft = (9 * 86400) + (23 * 3600) + (58 * 60) + 35;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Format time
    final d = (_secondsLeft / 86400).floor();
    final h = ((_secondsLeft % 86400) / 3600).floor();
    final m = ((_secondsLeft % 3600) / 60).floor();
    final s = _secondsLeft % 60;
    String pad(int v) => v.toString().padLeft(2, '0');

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Column(
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppColors.secondary, AppColors.warning],
                ).createShader(bounds),
                child: Text(
                  'THE ASCENT',
                  style: GoogleFonts.orbitron(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Bet on your progress. Conquer your goals. Reap extraordinary rewards.',
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // PTS Strip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.12),
              border: Border.all(color: AppColors.secondary.withOpacity(0.35)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Text('🎯', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOUR BET POINTS',
                        style: GoogleFonts.barlowCondensed(
                          color: AppColors.textMuted,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                        ),
                      ),
                      Text(
                        '${widget.user.betPoints} PTS',
                        style: GoogleFonts.orbitron(
                          color: AppColors.secondary,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'EARN MORE',
                    style: GoogleFonts.barlowCondensed(
                      color: Colors.black,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Active Ascent Card
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border.all(color: AppColors.secondary.withOpacity(0.25)),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                    color: AppColors.secondary.withOpacity(0.06),
                    blurRadius: 30)
              ],
            ),
            child: Column(
              children: [
                Container(
                  height: 1,
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        AppColors.secondary.withOpacity(0.6),
                        Colors.transparent
                      ],
                    ),
                  ),
                ),
                Text(
                  'ACTIVE ASCENT',
                  style: GoogleFonts.barlowCondensed(
                    color: AppColors.textMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Reach Level 10',
                  style: GoogleFonts.barlowCondensed(
                    color: AppColors.secondary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 18),

                // Ring
                SizedBox(
                  width: 130,
                  height: 130,
                  child: CircularPercentIndicator(
                    radius: 65,
                    lineWidth: 10,
                    percent: 0.7, // LVL 7 / 10
                    backgroundColor: Colors.white.withOpacity(0.07),
                    linearGradient: const LinearGradient(
                      colors: [Color(0xFF827717), AppColors.secondary],
                    ),
                    circularStrokeCap: CircularStrokeCap.round,
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'LVL',
                          style: GoogleFonts.barlowCondensed(
                            color: AppColors.textMuted,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.8,
                          ),
                        ),
                        Text(
                          '7',
                          style: GoogleFonts.orbitron(
                            color: AppColors.textPrimary,
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          '/ 10',
                          style: GoogleFonts.spaceGrotesk(
                            color: AppColors.textMuted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Countdown
                Text(
                  'TIME REMAINING',
                  style: GoogleFonts.barlowCondensed(
                    color: AppColors.warning,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _CountUnit(val: pad(d), lbl: 'DAYS'),
                    const _CountSep(),
                    _CountUnit(val: pad(h), lbl: 'HOURS'),
                    const _CountSep(),
                    _CountUnit(val: pad(m), lbl: 'MINS'),
                    const _CountSep(),
                    _CountUnit(val: pad(s), lbl: 'SECS'),
                  ],
                ),
                const SizedBox(height: 14),

                // Glory vs Peril
                Container(
                  padding: const EdgeInsets.only(top: 14),
                  decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: AppColors.border))),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('THE GLORY',
                                style: GoogleFonts.barlowCondensed(
                                    color: AppColors.success,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.5)),
                            Text('High-Roller Frame',
                                style: GoogleFonts.barlowCondensed(
                                    color: AppColors.textPrimary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                            Text('+ 500 Bonus XP',
                                style: GoogleFonts.spaceGrotesk(
                                    color: AppColors.success, fontSize: 11)),
                          ],
                        ),
                      ),
                      Container(width: 1, height: 40, color: AppColors.border),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('THE PERIL',
                                style: GoogleFonts.barlowCondensed(
                                    color: AppColors.danger,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.5)),
                            Text('Lose 50% current XP',
                                style: GoogleFonts.barlowCondensed(
                                    color: AppColors.textPrimary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600)),
                            Text('Streak reset to 0',
                                style: GoogleFonts.spaceGrotesk(
                                    color: AppColors.danger, fontSize: 11)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Available Bets
          Text(
            'PLACE A NEW BET',
            style: GoogleFonts.barlowCondensed(
              color: AppColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          _BetCard(
            title: '30-Day Streak',
            daysLeft: 16,
            desc: 'Maintain unbroken streak for 30 days',
            reward: '2× XP Boost 7 days',
            risk: 'Lose 100 pts',
            cost: 150,
            onBet: () => widget.onBet(150),
          ),
          _BetCard(
            title: 'Zero Corruption Week',
            daysLeft: 5,
            desc: 'Keep corruption at 0% for 7 full days',
            reward: '3-day Immunity',
            risk: 'Lose 60 pts',
            cost: 100,
            onBet: () => widget.onBet(100),
          ),
          const SizedBox(height: 14),

          // Hall of Legends
          Text(
            'HALL OF LEGENDS',
            style: GoogleFonts.barlowCondensed(
              color: AppColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          const _HallCard(
              title: 'Target: LVL 4',
              reward: '+500 XP',
              penalty: 'Lose 250 XP',
              isWon: true),
          const _HallCard(
              title: 'Target: LVL 3',
              reward: 'None',
              penalty: 'Lose 250 XP',
              isWon: false),
        ],
      ),
    );
  }
}

class _CountUnit extends StatelessWidget {
  final String val;
  final String lbl;

  const _CountUnit({required this.val, required this.lbl});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            val,
            style: GoogleFonts.orbitron(
                color: AppColors.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w900),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          lbl,
          style: GoogleFonts.barlowCondensed(
              color: AppColors.textMuted,
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2),
        ),
      ],
    );
  }
}

class _CountSep extends StatelessWidget {
  const _CountSep();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      child: Text(
        ':',
        style: GoogleFonts.orbitron(
            color: AppColors.textMuted,
            fontSize: 20,
            fontWeight: FontWeight.w900),
      ),
    );
  }
}

class _BetCard extends StatelessWidget {
  final String title;
  final int daysLeft;
  final String desc;
  final String reward;
  final String risk;
  final int cost;
  final VoidCallback onBet;

  const _BetCard({
    required this.title,
    required this.daysLeft,
    required this.desc,
    required this.reward,
    required this.risk,
    required this.cost,
    required this.onBet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: GoogleFonts.barlowCondensed(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.15),
                  border:
                      Border.all(color: AppColors.warning.withOpacity(0.35)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text('$daysLeft DAYS',
                    style: GoogleFonts.barlowCondensed(
                        color: AppColors.warning,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(desc,
              style: GoogleFonts.spaceGrotesk(
                  color: AppColors.textMuted, fontSize: 12)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Text('🟢', style: TextStyle(fontSize: 10)),
                    const SizedBox(width: 4),
                    Text(reward,
                        style: GoogleFonts.spaceGrotesk(
                            color: AppColors.success, fontSize: 12)),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    const Text('⚠️', style: TextStyle(fontSize: 10)),
                    const SizedBox(width: 4),
                    Text(risk,
                        style: GoogleFonts.spaceGrotesk(
                            color: AppColors.danger, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onBet,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.12),
                border:
                    Border.all(color: AppColors.secondary.withOpacity(0.35)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text('BET $cost PTS',
                    style: GoogleFonts.barlowCondensed(
                        color: AppColors.secondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700)),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _HallCard extends StatelessWidget {
  final String title;
  final String reward;
  final String penalty;
  final bool isWon;

  const _HallCard(
      {required this.title,
      required this.reward,
      required this.penalty,
      required this.isWon});

  @override
  Widget build(BuildContext context) {
    final color = isWon ? AppColors.success : AppColors.danger;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: color.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
              border: Border.all(color: color.withOpacity(0.4)),
            ),
            child: Center(
                child: Text('⚡', style: TextStyle(color: color, fontSize: 13))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.barlowCondensed(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text('Reward: $reward • Penalty: $penalty',
                    style: GoogleFonts.spaceGrotesk(
                        color: AppColors.textMuted, fontSize: 11)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(isWon ? 'WON' : 'LOST',
                style: GoogleFonts.barlowCondensed(
                    color: color, fontSize: 10, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }
}
