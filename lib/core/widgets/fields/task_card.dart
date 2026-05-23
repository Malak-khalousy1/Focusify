import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:shoop_app_firebase/core/models/task_model.dart';
import '../../config/enums.dart';
import '../../models/task_model_color.dart';

class AppTaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? trailing;
  final bool isCompact;

  const AppTaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.leading,
    this.trailing,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    bool isDone = task.status == TaskStatus.done;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: isCompact ? 10 : 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isCompact ? 15 : 20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 5,
                decoration: BoxDecoration(
                  color: task.statusColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                ),
              ),

              if (leading != null)
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: leading,
                )
              else
                const Gap(20),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: isCompact ? 10 : 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        task.title,
                        style: TextStyle(
                          fontSize: isCompact ? 14 : 16,
                          fontWeight: FontWeight.bold,
                          color: isDone ? Colors.grey : Colors.black,
                          decoration: isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      const Gap(6),
                      _buildInfoRow(),
                    ],
                  ),
                ),
              ),

              if (trailing != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: trailing,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          if (!isCompact && task.date != null) ...[
            _IconText(
              Icons.calendar_today_outlined,
              "${task.date!.day}/${task.date!.month}",
              Colors.green,
            ),
            const Gap(12),
          ],

          if (task.duration != null && task.duration! > 0) ...[
            _buildPomodoroCycles(),
            const Gap(12),
          ],

          _IconText(
            Icons.flag_outlined,
            task.priority.name.toUpperCase(),
            task.priorityColor,
          ),
        ],
      ),
    );
  }

  Widget _buildPomodoroCycles() {
    int completed = task.completedCycles ?? 0;
    int goal = task.duration ?? 0;

    bool isDone = task.status == TaskStatus.done;
    Color displayColor = isDone ? Colors.green : Colors.redAccent;

    return Row(
      children: [
        Icon(
          isDone ? Icons.check_circle_outline : Icons.timer_sharp,
          size: 14,
          color: displayColor,
        ),
        const Gap(4),
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            children: [
              TextSpan(
                text: "$completed",
                style: TextStyle(color: displayColor),
              ),
              TextSpan(
                text: " / $goal",
                style: TextStyle(color: displayColor.withOpacity(0.5)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _IconText(this.icon, this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 12, color: color),
        const Gap(4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
