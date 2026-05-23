import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:shoop_app_firebase/core/routes/routes.dart';
import 'package:shoop_app_firebase/core/style/repo.dart';
import '../../core/config/enums.dart';
import '../../core/widgets/buttons/app_filter_bar.dart';
import '../../core/widgets/loading/app_empty_state.dart';
import 'controller.dart';
import '../../../core/services/state_management/obs_builder.dart';
import '../../../core/models/task_model.dart';
import 'widget/task_list_item.dart';

class TasksPage extends GetView<TasksController> {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: Column(
        children: [
          _TasksHeader(controller: controller),
            const Gap(15),
          Expanded(
            child: ObsBuilder<List<TaskModel>>(
              obs: controller.tasksObs,
              loadingBuilder: (_) => const Center(child: CircularProgressIndicator(color: StyleRepo.green)),
              errorBuilder: (_, error) => Center(child: Text("Error: $error")),
              builder: (ctx, allTasks) {
               // final filtered = controller.filterTasksByTime(allTasks, controller.selectedFilter.value);
                final filtered = controller.filteredTasks;
                if (filtered.isEmpty) return _buildTasksEmptyState();

                final active = filtered.where((t) => t.status != TaskStatus.done).toList();
                final done = filtered.where((t) => t.status == TaskStatus.done).toList();

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
                  children: [
                    ...active.map((task) => TaskListItem(task: task, controller: controller)),
                    if (done.isNotEmpty) ...[
                      const _SectionHeader(title: "Completed"),
                      ...done.map((task) => TaskListItem(task: task, controller: controller)),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksEmptyState() {
    String filter = controller.selectedFilter.value;
    return AppEmptyState(
      title: filter == "All" ? "No Tasks Yet" : "No Tasks for $filter",
      subtitle: "You have a clear schedule. Time to relax or plan ahead!",
      onActionPressed: () => Get.toNamed(Pages.addTask.value),
      actionLabel: "Create New Task",
    );
  }
}

class _TasksHeader extends StatelessWidget {
  final TasksController controller;
  const _TasksHeader({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 8, 20, 25),
      decoration: _headerDecoration(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Calendar", style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Colors.white)),
              _buildAddButton(),
            ],
          ),
          const Gap(10),
          AppFilterBar(
            selectedFilter: controller.selectedFilter,
            activeColor: Colors.white,
            inactiveTextColor: Colors.white.withOpacity(0.7),
          ),
        ],
      ),
    );
  }

  BoxDecoration _headerDecoration() => BoxDecoration(
    color: StyleRepo.green,
    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(35)),
    boxShadow: [BoxShadow(color: StyleRepo.green.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
  );

  Widget _buildAddButton() => IconButton(
    onPressed: () => Get.toNamed(Pages.addTask.value),
    icon: const CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.add_rounded, color: Colors.green)),
  );
}


class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: StyleRepo.grey)),
    );
  }
}
