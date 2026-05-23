import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/widgets/buttons/app_filter_bar.dart';
import '../../../../core/widgets/fields/task_card.dart';
import '../../../../core/widgets/loading/app_empty_state.dart';
import '../../../../core/style/repo.dart';
import '../home_controller.dart';

class TaskSelectionSheet extends GetView<HomeController> {
  const TaskSelectionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          const Gap(15),
          const _SheetHandle(),
          _buildHeader(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppFilterBar(
              selectedFilter: controller.selectedFilter,
              activeColor: Colors.white,
              inactiveTextColor: Colors.grey.withOpacity(0.7),
            ),
          ),
          const Gap(20),
          _buildTasksList(),
        ],
      ),
    );
  }

  Widget _buildHeader() => Padding(
    padding: const EdgeInsets.all(25),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Select Task",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        IconButton(
          onPressed: () => Get.toNamed(Pages.addTask.value),
          icon: const Icon(
            Icons.add_box_rounded,
            color: StyleRepo.green,
            size: 30,
          ),
        ),
      ],
    ),
  );

  Widget _buildTasksList() => Expanded(
    child: Obx(() {
      final tasks = controller.filteredTasks;
      if (tasks.isEmpty) {
        return const AppEmptyState(
          title: "No tasks found",
          subtitle: "Try changing the filter or add a new task",
          icon: Icons.assignment_late_outlined,
        );
      }
      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: tasks.length,
        itemBuilder: (context, index) => AppTaskCard(
          task: tasks[index],
          isCompact: false,
          // onTap: () {
          //   controller.selectedTask.value = tasks[index];
          //   Get.back();
          // },
          trailing: IconButton(
            onPressed: () {
              Get.find<HomeController>().startFocusingOnTask(tasks[index]);
            },
            icon: const Icon(
              Icons.play_circle_fill_rounded,
              color: StyleRepo.green,
              size: 35,
            ),
          ),
        ),
      );
    }),
  );
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
