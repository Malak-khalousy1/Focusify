import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_snackbar.dart';
import '../controller.dart';
import '../task_form_mixin.dart';

class AddTaskController extends GetxController  with TaskActionsMixin{
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final durationController = TextEditingController();


Future<void> submitTask() async {
  if (!(formKey.currentState?.validate() ?? false)) return;

  try {
    await Get.find<TasksController>().createAndAddTask(
      title: titleController.text,
      description: descController.text,
      priority: selectedPriority.value,
      status: selectedStatus.value,
      date: selectedDate.value,
      durationStr: durationController.text,
    );

    Get.back();
    AppSnackbar.success(
      title: "Success",
      message: "Task created successfully",
    );
  } catch (e) {
    AppSnackbar.error(
      title: "Error",
      message:"Failed to save task: $e",
    );
  }
}

  @override
  void onClose() {
    titleController.dispose();
    descController.dispose();
    durationController.dispose();
    super.onClose();
  }
}
