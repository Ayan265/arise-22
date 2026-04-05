// lib/models/task_model.dart

enum TaskType { daily, weekly, challenge }

enum TaskStatus { pending, inProgress, completed, failed }

enum TaskCategory { learning, health, finance, mindset, skill }

class TaskModel {
  final String id;
  final String title;
  final String description;
  final TaskType type;
  final TaskStatus status;
  final TaskCategory category;
  final int xpReward;
  final int? timeLimit; // minutes. null = no limit
  final DateTime? deadline;
  final bool isUrgent;
  final String? linkedObjective;

  const TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.status,
    required this.category,
    required this.xpReward,
    this.timeLimit,
    this.deadline,
    this.isUrgent = false,
    this.linkedObjective,
  });

  bool get isCompleted => status == TaskStatus.completed;
  bool get isFailed => status == TaskStatus.failed;

  String get categoryIcon {
    switch (category) {
      case TaskCategory.learning:
        return '📚';
      case TaskCategory.health:
        return '💪';
      case TaskCategory.finance:
        return '💰';
      case TaskCategory.mindset:
        return '🧠';
      case TaskCategory.skill:
        return '⚡';
    }
  }

  TaskModel copyWith({TaskStatus? status}) {
    return TaskModel(
      id: id,
      title: title,
      description: description,
      type: type,
      status: status ?? this.status,
      category: category,
      xpReward: xpReward,
      timeLimit: timeLimit,
      deadline: deadline,
      isUrgent: isUrgent,
      linkedObjective: linkedObjective,
    );
  }
}

// ──────────────────
// Demo task seed data
// ──────────────────
final List<TaskModel> demoTasks = [
  const TaskModel(
    id: 't_001',
    title: 'Study 1 Stock Market Industry',
    description: 'Research any one sector: tech, pharma, FMCG, or energy.',
    type: TaskType.daily,
    status: TaskStatus.completed,
    category: TaskCategory.learning,
    xpReward: 40,
    linkedObjective: 'BUILD WEALTH & CAREER',
  ),
  const TaskModel(
    id: 't_002',
    title: 'Morning Workout — 45 Minutes',
    description: 'Complete your planned workout. No excuses.',
    type: TaskType.daily,
    status: TaskStatus.inProgress,
    category: TaskCategory.health,
    xpReward: 35,
    timeLimit: 45,
    isUrgent: false,
    linkedObjective: 'BUILD WEALTH & CAREER',
  ),
  const TaskModel(
    id: 't_003',
    title: 'Deep Work Block — 2 Hours',
    description: 'Phone off, one task. Track it with a timer.',
    type: TaskType.daily,
    status: TaskStatus.pending,
    category: TaskCategory.skill,
    xpReward: 50,
    timeLimit: 120,
    isUrgent: true,
    linkedObjective: 'BUILD WEALTH & CAREER',
  ),
  const TaskModel(
    id: 't_004',
    title: 'Read 20 Pages',
    description: 'Any finance, self-dev, or strategy book.',
    type: TaskType.daily,
    status: TaskStatus.pending,
    category: TaskCategory.mindset,
    xpReward: 25,
    linkedObjective: 'BUILD WEALTH & CAREER',
  ),
  TaskModel(
    id: 't_005',
    title: 'Weekly Financial Review',
    description: 'Track expenses, savings, and micro-investments.',
    type: TaskType.weekly,
    status: TaskStatus.pending,
    category: TaskCategory.finance,
    xpReward: 100,
    deadline: DateTime.now().add(const Duration(days: 3)),
    linkedObjective: 'BUILD WEALTH & CAREER',
  ),
  const TaskModel(
    id: 't_006',
    title: 'Cold Shower — 3 Minutes',
    description: 'Discipline the body, sharpen the mind.',
    type: TaskType.daily,
    status: TaskStatus.pending,
    category: TaskCategory.health,
    xpReward: 20,
  ),
];

// Leader board mock data
class LeaderEntry {
  final String name;
  final int level;
  final int xp;
  final int streak;
  final String tier;
  final int rank;

  const LeaderEntry({
    required this.name,
    required this.level,
    required this.xp,
    required this.streak,
    required this.tier,
    required this.rank,
  });
}

final List<LeaderEntry> demoLeaderboard = [
  const LeaderEntry(
      name: 'VIKRAM',
      level: 52,
      xp: 98400,
      streak: 210,
      tier: 'DIAMOND',
      rank: 1),
  const LeaderEntry(
      name: 'ARJUN',
      level: 47,
      xp: 82100,
      streak: 180,
      tier: 'PLATINUM',
      rank: 2),
  const LeaderEntry(
      name: 'ROHAN',
      level: 41,
      xp: 71500,
      streak: 135,
      tier: 'PLATINUM',
      rank: 3),
  const LeaderEntry(
      name: 'DEV', level: 38, xp: 63200, streak: 90, tier: 'GOLD', rank: 4),
  const LeaderEntry(
      name: 'AYAAN', level: 33, xp: 54900, streak: 76, tier: 'GOLD', rank: 5),
  const LeaderEntry(
      name: 'KIRAN', level: 29, xp: 46700, streak: 60, tier: 'SILVER', rank: 6),
  const LeaderEntry(
      name: 'ARYAN', level: 7, xp: 3250, streak: 14, tier: 'RECRUIT', rank: 42),
];
