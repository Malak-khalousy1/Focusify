import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:gap/gap.dart';
import '../../../core/config/enums.dart';
import '../../../core/widgets/buttons/app_segmented_selector.dart';
import '../../../core/widgets/buttons/elevated_button.dart';
import '../../../core/widgets/fields/app_date_picker_field.dart';

import '../../../core/widgets/fields/custom_text_field.dart';
import 'controller.dart';
import '../../../core/utils/validator.dart';
import 'widgets/add_task_header.dart';

class AddTaskPage extends GetView<AddTaskController> {
  const AddTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5BAE75),
      body: Stack(
        children: [
          const AddTaskHeader(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: Get.height * 0.87,
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Form(
                key: controller.formKey,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //const Gap(10),
                      _buildSectionTitle("Task Details"),
                      FadeInDown(
                        child: CustomTextField(
                          label: "Task Title",
                          prefixIcon: Icons.edit,
                          controller: controller.titleController,
                          validator: Validator.notNull,
                        ),
                      ),
                      const Gap(15),

                      // _buildSectionTitle("Date"),
                      FadeInDown(
                        delay: const Duration(milliseconds: 100),
                        child: Obx(() {
                          return AppDatePickerField(
                            label: "Date",
                            value: controller.formattedDate,
                            onTap: () => controller.pickDate(context),
                          );
                        }),
                      ),
                      const Gap(15),

                      //_buildSectionTitle("Duration"),
                      FadeInDown(
                        delay: const Duration(milliseconds: 200),
                        child: CustomTextField(
                          label: "Duration",
                          prefixIcon: Icons.timer_outlined,
                          controller: controller.durationController,
                          suffixText: "Cycles",
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const Gap(15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionTitle("Priority"),
                          Obx(
                            () => AppChoiceSelector<TaskPriority>(
                              items: TaskPriority.values,
                              selectedItem: controller.selectedPriority.value,
                              onSelected: (p) => controller.updatePriority(p),
                              labelBuilder: (p) => p.name.toUpperCase(),
                            ),
                          ),
                          const Gap(10),
                          _buildSectionTitle("Status"),
                          Obx(
                            () => AppChoiceSelector<TaskStatus>(
                              items: TaskStatus.values,
                              selectedItem: controller.selectedStatus.value,

                              onSelected: (s) => controller.updateStatus(s),
                              labelBuilder: (s) => s.displayName,
                              //activeColor: Colors.blueAccent,
                            ),
                          ),
                        ],
                      ),

                      const Gap(20),
                      _buildSectionTitle("Description"),
                      CustomTextField(
                        label: "Description",
                        controller: controller.descController,
                        maxLines: 4,
                        keyboardType: TextInputType.multiline,
                        hintText: "Write your task description here...",
                        validator: Validator.notNull,
                      ),
                      const Gap(30),

                      FadeInUp(
                        delay: const Duration(milliseconds: 400),
                        child: AppElevatedButton(
                          text: "+ CREATE TASK",
                          onPressed: () => controller.submitTask(),
                        ),
                      ),
                      const Gap(40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
