import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shoop_app_firebase/core/utils/app_dialog.dart';
import '../../../core/models/task_model.dart';
import '../../../core/config/enums.dart';
import '../../../core/utils/app_snackbar.dart';
import '../controller.dart';
import '../task_form_mixin.dart';

class TaskDetailController extends GetxController with TaskActionsMixin {
  late final String _taskId;
  final TasksController _tasksCtrl = Get.find<TasksController>();

  final isEditing = false.obs;
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final durationController = TextEditingController();

  TaskModel? get task =>
      _tasksCtrl.tasksObs.data?.firstWhereOrNull((t) => t.id == _taskId);

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is TaskModel) {
      _taskId = (Get.arguments as TaskModel).id;
      _fillData();
      ever(_tasksCtrl.tasksObs.status.obs, (_) {
        if (!isEditing.value) _fillData();
      });
    } else {
      _handleEmptyData();
    }
  }

  void _fillData() {
    final currentTask = task;
    if (currentTask == null) return;

    titleController.text = currentTask.title;
    descController.text = currentTask.description;
    durationController.text = currentTask.duration?.toString() ?? "";

    selectedPriority.value = currentTask.priority;
    selectedStatus.value = currentTask.status;
    selectedDate.value = currentTask.date;
  }

  void toggleEditMode() {
    if (isEditing.value) _fillData();
    isEditing.toggle();
  }

  Future<void> handleMainAction() async {
    try {
      if (isEditing.value) {
        bool isSaved = await _saveTask();
        if (!isSaved) return;
      } else {
        await _toggleStatus();
      }
      AppSnackbar.success(
      title: "Success",
      message: "The task was successfully updated",
    );
    } catch (e) {
      AppSnackbar.error(
      title: "Error",
      message: e.toString(),
    );
    }
  }


 Future<bool> _saveTask() async {
  if (!(formKey.currentState?.validate() ?? false)) return false;

  final currentTask = task;
  if (currentTask == null) {
     AppSnackbar.error(title: "Error", message: "Task not found");
     return false;
  }


  await _tasksCtrl.updateExistingTask(
    originalTask: currentTask,
    title: titleController.text,
    description: descController.text,
    priority: selectedPriority.value,
    status: selectedStatus.value,
    date: selectedDate.value,
    durationStr: durationController.text,
  );

  isEditing.value = false;
  return true;
}
  Future<void> _toggleStatus() async {
    final newStatus = task!.status == TaskStatus.done
        ? TaskStatus.pending
        : TaskStatus.done;
    await _tasksCtrl.updateTask(task!.copyWith(status: newStatus));
  }

  void _handleEmptyData() {
    Future.delayed(Duration.zero, () {
      Get.back();
      AppSnackbar.error(
      title: "Error",
      message: "Task data not found",
    );
    });
  }

Future<void> deleteTask() async {
    AppDialog.showConfirmDialog(
      title: "Delete Task",
      message: "This action cannot be undone. Are you sure you want to delete this task?",
      confirmText: "Delete",
      onConfirm: () async {
        try {
          await _tasksCtrl.deleteTask(_taskId);
          Get.back(); 
          Get.back(); 
          AppSnackbar.success(
            title: "Deleted", 
            message: "Task has been removed successfully",
          );
        } catch (e) {
          Get.back(); 
          AppSnackbar.error(title: "Error", message: "Could not delete task");
        }
      },
    );
  }

  @override
  void onClose() {
    titleController.dispose();
    descController.dispose();
    durationController.dispose();
    super.onClose();
  }
}
