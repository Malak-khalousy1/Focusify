import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/enums.dart';
import 'add_task/widgets/task_date_picker_field.dart';

mixin TaskActionsMixin {

  final selectedPriority = TaskPriority.none.obs;
  final selectedStatus = TaskStatus.pending.obs;
  final selectedDate = Rxn<DateTime>();


  void updatePriority(TaskPriority p) => selectedPriority.value = p;
  
  void updateStatus(TaskStatus s) => selectedStatus.value = s;
  
  void updateDate(DateTime d) => selectedDate.value = d;
    void updateSelectedDate(DateTime date) {
    selectedDate.value = date;
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await AppBottomSheet.showDatePicker(
      initialDate: selectedDate.value ?? DateTime.now(),
    );
    if (picked != null) {
      updateSelectedDate(picked);
    }
  }

  String get formattedDate => selectedDate.value != null 
      ? "${selectedDate.value!.year}-${selectedDate.value!.month.toString().padLeft(2, '0')}-${selectedDate.value!.day.toString().padLeft(2, '0')}" 
      : "Select Date";
}