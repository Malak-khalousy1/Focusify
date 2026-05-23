import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shoop_app_firebase/core/style/repo.dart';

import '../../../core/config/enums.dart';
import '../../../core/models/task_model.dart';
import '../../../core/routes/routes.dart';
import '../../../core/widgets/fields/task_card.dart';
import '../../app/home/home_controller.dart';
import '../controller.dart';

class TaskListItem extends StatelessWidget {
  final TaskModel task;
  final TasksController controller;

  const TaskListItem({super.key, required this.task, required this.controller});

  @override
  Widget build(BuildContext context) {
    final bool isDone = task.status == TaskStatus.done;

    return AppTaskCard(
      task: task,
      onTap: () => Get.toNamed(Pages.taskDetails.value, arguments: task),
      leading: IconButton(
        onPressed: () => controller.toggleTaskCompletion(task),
        icon: Icon(
          isDone ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
          color: isDone ? Colors.green : Colors.grey.withOpacity(0.4),
          size: 26,
        ),
      ),
      trailing: _buildTrailing(isDone),
    );
  }

  Widget _buildTrailing(bool isDone) {
    if (!isDone && (task.duration ?? 0) > 0) {
      return IconButton(
       onPressed: () {
          // استدعاء دالة الربط من الهوم كنترولر
          Get.find<HomeController>().startFocusingOnTask(task);
          
          // اختيارياً: الانتقال لتبويب العداد إذا كنت تستخدم BottomNavBar
        },
        icon: const Icon(Icons.play_circle_fill_rounded, color: StyleRepo.green, size: 35),
      );
    }
    return const SizedBox(width: 10);
  }
}