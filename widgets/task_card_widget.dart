// lib/widgets/task_card_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/task_model.dart';

class TaskCardWidget extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onComplete;

  const TaskCardWidget({
    super.key,
    required this.task,
    required this.onComplete,
  });

  Color get _statusColor {
    switch (task.status) {
      case TaskStatus.completed:
        return AppColors.success;
      case TaskStatus.inProgress:
        return AppColors.accent;
      case TaskStatus.failed:
        return AppColors.danger;
      case TaskStatus.pending:
        return task.isUrgent ? AppColors.warning : AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: task.isCompleted
            ? AppColors.success.withOpacity(0.05)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: task.isCompleted
              ? AppColors.success.withOpacity(0.3)
              : task.isUrgent
                  ? AppColors.warning.withOpacity(0.4)
                  : AppColors.border,
          width: task.isUrgent ? 1.5 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            // Category icon + complete checkbox
            GestureDetector(
              onTap: task.isCompleted ? null : onComplete,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _statusColor.withOpacity(0.5),
                  ),
                ),
                child: Center(
                  child: task.isCompleted
                      ? const Icon(Icons.check_rounded,
                          color: AppColors.success, size: 22)
                      : Text(
                          task.categoryIcon,
                          style: const TextStyle(fontSize: 20),
                        ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Task info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (task.isUrgent)
                        Container(
                          margin: const EdgeInsets.only(right: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: AppColors.warning.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'URGENT',
                            style: GoogleFonts.rajdhani(
                              color: AppColors.warning,
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      Flexible(
                        child: Text(
                          task.title,
                          style: GoogleFonts.rajdhani(
                            color: task.isCompleted
                                ? AppColors.textMuted
                                : AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.description,
                    style: GoogleFonts.exo2(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // XP reward
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '+${task.xpReward}',
                  style: GoogleFonts.rajdhani(
                    color: task.isCompleted
                        ? AppColors.textMuted
                        : AppColors.secondary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'XP',
                  style: GoogleFonts.rajdhani(
                    color: AppColors.textMuted,
                    fontSize: 10,
                    letterSpacing: 1,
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
