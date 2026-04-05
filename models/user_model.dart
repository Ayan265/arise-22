// lib/models/user_model.dart

class UserModel {
  final String id;
  final String name;
  final String mainObjective;
  final String emotionalReason; // e.g. "earn money to marry the one I love"
  final String avatarUrl;
  final int totalXP;
  final int level;
  final int dailyXP;
  final int streakDays;
  final int corruptionPercent; // 0–100: rises when forbidden zone broken
  final int betPoints;
  final List<String> forbiddenHabits;
  final DateTime lastActiveDate;
  final int rank; // leaderboard rank

  const UserModel({
    required this.id,
    required this.name,
    required this.mainObjective,
    required this.emotionalReason,
    required this.avatarUrl,
    required this.totalXP,
    required this.level,
    required this.dailyXP,
    required this.streakDays,
    required this.corruptionPercent,
    required this.betPoints,
    required this.forbiddenHabits,
    required this.lastActiveDate,
    required this.rank,
  });

  // XP needed to reach the next level. Like in games:
  // Level 1 → 2 = 500 XP, Level 2 → 3 = 1200 XP, etc.
  int get xpForNextLevel => (level * 500) + (level * level * 50);

  // How much XP the user has earned *within* their current level
  int get xpInCurrentLevel => (totalXP - _xpForLevel(level)).clamp(0, 999999);

  // Safe progress percentage for the UI progress bars (0.0 to 1.0)
  double get levelProgress =>
      (xpInCurrentLevel / xpForNextLevel.clamp(1, 999999)).clamp(0.0, 1.0);

  // Calculates total XP required to simply reach a specific level
  int _xpForLevel(int lvl) {
    int total = 0;
    for (int i = 1; i < lvl; i++) {
      total += (i * 500) + (i * i * 50);
    }
    return total;
  }

  // Daily XP cap = 200 per day at early levels
  int get dailyXPCap => 200 + (level * 20);

  // Safe daily progress percentage
  double get dailyProgress => (dailyXP / dailyXPCap).clamp(0.0, 1.0);

  String get tierName {
    if (level < 5) return 'RECRUIT';
    if (level < 10) return 'BRONZE';
    if (level < 20) return 'SILVER';
    if (level < 35) return 'GOLD';
    if (level < 50) return 'PLATINUM';
    if (level < 75) return 'DIAMOND';
    return 'LEGEND';
  }

  bool get isCorrupted => corruptionPercent > 70;
  bool get isDangerZone => corruptionPercent > 40;

  UserModel copyWith({
    int? totalXP,
    int? level,
    int? dailyXP,
    int? streakDays,
    int? corruptionPercent,
    int? betPoints,
  }) {
    return UserModel(
      id: id,
      name: name,
      mainObjective: mainObjective,
      emotionalReason: emotionalReason,
      avatarUrl: avatarUrl,
      totalXP: totalXP ?? this.totalXP,
      level: level ?? this.level,
      dailyXP: dailyXP ?? this.dailyXP,
      streakDays: streakDays ?? this.streakDays,
      corruptionPercent: corruptionPercent ?? this.corruptionPercent,
      betPoints: betPoints ?? this.betPoints,
      forbiddenHabits: forbiddenHabits,
      lastActiveDate: lastActiveDate,
      rank: rank,
    );
  }
}

// ─────────────────────────────────────────────
// Dummy seed data
// ─────────────────────────────────────────────
final demoUser = UserModel(
  id: 'u_001',
  name: 'Ayan',
  mainObjective: 'Become a world-class software engineer.',
  emotionalReason: 'Build the life they said you couldn\'t.',
  avatarUrl: '',
  // FIXED: Adjusted totalXP to mathematically make sense for a Level 7 user
  // (Requires 15,050 XP to hit level 7. 17,500 means they are working towards Level 8)
  totalXP: 17500,
  level: 7,
  dailyXP: 120,
  streakDays: 5,
  corruptionPercent: 25,
  betPoints: 850,
  forbiddenHabits: [
    'Mindless scrolling on social media',
    'Eating junk food',
  ],
  lastActiveDate: DateTime.now(),
  rank: 77,
);
