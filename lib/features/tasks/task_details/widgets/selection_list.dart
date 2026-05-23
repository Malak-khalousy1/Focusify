import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import '../controller.dart';
import '../../../../core/config/enums.dart';
import '../../../../core/widgets/buttons/app_segmented_selector.dart'; // تأكدي من مسار AppChoiceSelector

class SelectionSection extends GetView<TaskDetailController> {
  const SelectionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel("Priority"),
        Obx(
          () => AppChoiceSelector<TaskPriority>(
            items: TaskPriority.values,
            selectedItem: controller.selectedPriority.value,
            onSelected: controller.isEditing.value 
                ? (p) => controller.selectedPriority.value = p 
                : (p) {}, 
            labelBuilder: (p) => p.name.toUpperCase(),
          ),
        ),
        const Gap(10),
        _buildLabel("Status"),
        Obx(
          () => AppChoiceSelector<TaskStatus>(
            items: TaskStatus.values,
            selectedItem: controller.selectedStatus.value,
            onSelected: controller.isEditing.value 
                ? (s) => controller.selectedStatus.value = s 
                : (s) {},
            labelBuilder: (s) => s.displayName,
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold, 
            fontSize: 16,
            color: Color(0xFF2D3142),
          ),
        ),
      );
}