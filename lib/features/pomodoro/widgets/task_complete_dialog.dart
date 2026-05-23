// features/pomodoro/widgets/task_complete_dialog.dart
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/style/repo.dart';

class TaskCompleteDialog extends StatelessWidget {
  final String taskTitle;
  final VoidCallback onSelectNewTask;
  final VoidCallback onIgnore;

  const TaskCompleteDialog({
    super.key,
    required this.taskTitle,
    required this.onSelectNewTask,
    required this.onIgnore,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.stars_rounded, color: StyleRepo.green, size: 80),
            const Gap(15),
            const Text("Great Work! 🎉", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Gap(10),
            Text(
             "You have successfully completed:\n $taskTitle\n Would you like to start another task?",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
            const Gap(25),
            _buildButton("Select New Task", StyleRepo.green, Colors.white, onSelectNewTask),
            const Gap(10),
            _buildButton("Ignore for now", Colors.transparent, Colors.grey[500]!, onIgnore, isTextOnly: true),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String label, Color bg, Color text, VoidCallback press, {bool isTextOnly = false}) {
    return SizedBox(
      width: double.infinity,
      child: isTextOnly 
        ? TextButton(onPressed: press, child: Text(label, style: TextStyle(color: text, fontWeight: FontWeight.w600)))
        : ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: bg,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: press,
            child: Text(label, style: TextStyle(color: text, fontWeight: FontWeight.bold)),
          ),
    );
  }
}