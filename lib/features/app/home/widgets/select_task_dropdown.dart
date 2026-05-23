import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import '../../../../core/style/repo.dart';
import '../home_controller.dart';
import 'task_selection_sheet.dart';

class SelectTaskDropdown extends GetView<HomeController> {
  const SelectTaskDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.bottomSheet(
        const TaskSelectionSheet(),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 25),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 15),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.assignment_outlined, color: StyleRepo.green),
            const Gap(15),
            Expanded(
              child: Obx(() {
                final task = controller.selectedTask.value;
                if (task == null) {
                  return const Text(
                    "Select Task to Focus",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Gap(5),
                    _buildTaskDetails(task),
                  ],
                );
              }),
            ),
            const Icon(Icons.keyboard_arrow_down, color: StyleRepo.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskDetails(task) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          if (task.date != null) ...[
            _SmallIconText(
              Icons.calendar_today_outlined,
              "${task.date!.day}/${task.date!.month}",
              Colors.green,
            ),
            const Gap(10),
          ],

          _buildCyclesIndicator(task),
          const Gap(10),

          
          // _SmallIconText(
          //   Icons.flag_outlined,
          //   task.priority.toString().split('.').last.toUpperCase(),
          //   task.priorityColor, 
          // ),
        ],
      ),
    );
  }

  Widget _buildCyclesIndicator(task) {
    int completed = task.completedCycles ?? 0;
    int goal = task.duration ?? 0;
    return Row(
      children: [
        const Icon(Icons.timer_sharp, size: 12, color: Colors.redAccent),
        const Gap(4),
        Text(
          "$completed / $goal",
          style: const TextStyle(
            fontSize: 11,
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _SmallIconText extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _SmallIconText(this.icon, this.label, this.color);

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
