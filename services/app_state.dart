// lib/services/app_state.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/user_model.dart';
import '../models/task_model.dart';

class AppState extends ChangeNotifier {
  UserModel _user = demoUser;
  final List<TaskModel> _tasks = List.from(demoTasks);

  bool _showMotivationalQuote = true;
  String _currentQuote = _quotes[0];
  int _quoteIndex = 0;

  // ─── GETTERS ───────────────────────────────────────────────────────────────

  UserModel get user => _user;
  List<TaskModel> get tasks => _tasks;
  bool get showMotivationalQuote => _showMotivationalQuote;
  String get currentQuote => _currentQuote;

  List<TaskModel> get dailyTasks =>
      _tasks.where((t) => t.type == TaskType.daily).toList();

  List<TaskModel> get weeklyTasks =>
      _tasks.where((t) => t.type == TaskType.weekly).toList();

  List<TaskModel> get urgentTasks =>
      _tasks.where((t) => t.isUrgent && !t.isCompleted).toList();

  int get completedTodayCount => dailyTasks.where((t) => t.isCompleted).length;

  int get totalDailyCount => dailyTasks.length;

  double get dailyCompletionRate =>
      totalDailyCount == 0 ? 0 : completedTodayCount / totalDailyCount;

  // ─── TASK COMPLETION ──────────────────────────────────────────────────────

  void completeTask(String taskId) {
    final idx = _tasks.indexWhere((t) => t.id == taskId);
    if (idx == -1) return;

    final task = _tasks[idx];
    if (task.isCompleted) return;

    // 1. Mark completed
    _tasks[idx] = task.copyWith(status: TaskStatus.completed);

    // 2. Process XP + Level
    _addXpAndProcessGrowth(task.xpReward);

    // 3. Haptic feedback (safe)
    _safeHaptic(() => HapticFeedback.heavyImpact());

    notifyListeners();
  }

  // ─── XP + LEVEL SYSTEM ────────────────────────────────────────────────────

  void _addXpAndProcessGrowth(int gainedXp) {
    int newTotalXp = _user.totalXP + gainedXp;
    int newDailyXp = _user.dailyXP + gainedXp;
    int currentLevel = _user.level;

    // Level-up loop (handles multi-level jumps)
    while (newTotalXp >= _xpRequiredForLevel(currentLevel + 1)) {
      currentLevel++;
      _triggerLevelUpVibe(currentLevel);
    }

    _user = _user.copyWith(
      totalXP: newTotalXp,
      dailyXP: newDailyXp,
      level: currentLevel,
    );
  }

  // XP curve (controlled scaling)
  int _xpRequiredForLevel(int level) {
    int total = 0;
    for (int i = 1; i < level; i++) {
      total += (i * 500) + (i * i * 50);
    }
    return total;
  }

  void _triggerLevelUpVibe(int level) {
    _safeHaptic(() => HapticFeedback.vibrate());
    debugPrint("LEVEL UP → Level $level");
  }

  // ─── FORBIDDEN ZONE ───────────────────────────────────────────────────────

  void triggerForbiddenZone(String habit) {
    // Strong failure feedback
    _safeHaptic(() => HapticFeedback.vibrate());

    Future.delayed(const Duration(milliseconds: 150), () {
      _safeHaptic(() => HapticFeedback.heavyImpact());
    });

    final newCorruption = (_user.corruptionPercent + 15).clamp(0, 100);
    final newXP = (_user.totalXP - 50).clamp(0, 999999);

    _user = _user.copyWith(
      corruptionPercent: newCorruption,
      totalXP: newXP,
      streakDays: 0,
    );

    notifyListeners();
  }

  // ─── UI CONTROLS ──────────────────────────────────────────────────────────

  void dismissQuote() {
    _showMotivationalQuote = false;
    notifyListeners();
  }

  void nextQuote() {
    _quoteIndex = (_quoteIndex + 1) % _quotes.length;
    _currentQuote = _quotes[_quoteIndex];
    notifyListeners();
  }

  void addBetPoints(int points) {
    _user = _user.copyWith(
      betPoints: _user.betPoints + points,
    );
    notifyListeners();
  }

  // ─── SAFE HAPTIC WRAPPER ──────────────────────────────────────────────────

  void _safeHaptic(VoidCallback action) {
    try {
      action();
    } catch (_) {
      // Prevent crash on unsupported platforms (web/desktop)
    }
  }

  // ─── QUOTES ───────────────────────────────────────────────────────────────

  static const List<String> _quotes = [
    '"Every day you delay, someone else is getting ahead. The time is NOW."',
    '"Pain is temporary. Regret is permanent."',
    '"Your future self is watching. Don\'t disappoint him."',
    '"The version of you that wins — he didn\'t quit."',
    '"Discipline is choosing what you want MOST over what you want NOW."',
    '"Hard work beats talent when talent doesn\'t work hard."',
    '"The grind doesn\'t care about your feelings."',
    '"Build the life they said you couldn\'t."',
  ];
}
