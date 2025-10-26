import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/task_entity.dart';
import '../../core/constants/app_colors.dart';
import '../controllers/task_controller.dart';

class TaskCard extends StatelessWidget {
  final TaskEntity task;

  const TaskCard({
    Key? key,
    required this.task,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();

    final bool done = task.isCompleted;

    // Colores con buen contraste según estado
    final Color bg = done ? AppColors.primary : Colors.transparent;
    final Color border = done ? AppColors.primary : Colors.black12;
    final Color titleColor = done ? Colors.white : AppColors.textPrimary;
    final Color descColor = done ? Colors.white70 : AppColors.secondaryText;
    final Color timeMain = done ? Colors.white : AppColors.textPrimary;
    final Color timeSub = done ? Colors.white70 : AppColors.secondaryText;
    final Color checkBorder = done ? AppColors.primary : AppColors.pendingTask;
    final Color checkFill = done ? AppColors.primary : Colors.transparent;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Time section
          SizedBox(
            width: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('HH:mm').format(task.startTime),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: timeMain,
                  ),
                ),
                Text(
                  '- ${DateFormat('HH:mm').format(task.endTime)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: timeSub,
                  ),
                ),
              ],
            ),
          ),

          // Image thumbnail (optional)
          if (task.imageUrl != null && task.imageUrl!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  task.imageUrl!,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 56,
                    height: 56,
                    color: AppColors.cardBackground,
                    child: const Icon(Icons.broken_image, color: AppColors.secondaryText),
                  ),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const SizedBox(
                      width: 56,
                      height: 56,
                      child: Center(
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

          // Task content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                    decoration: done ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  (task.description.isNotEmpty ? task.description : 'Sin notas'),
                  style: TextStyle(
                    fontSize: 14,
                    color: descColor,
                  ),
                ),
              ],
            ),
          ),

          // Checkbox
          GestureDetector(
            onTap: () => controller.toggleTaskCompletion(task.id),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: checkFill,
                border: Border.all(color: checkBorder, width: 2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: done
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
