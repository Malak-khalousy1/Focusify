import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:animate_do/animate_do.dart';

import '../../../core/style/repo.dart';
import '../../../core/utils/validator.dart';
import '../../../core/widgets/buttons/elevated_button.dart';
import '../../../core/widgets/fields/app_date_picker_field.dart';
import '../../../core/widgets/fields/custom_text_field.dart';

import 'controller.dart';
import 'widgets/selection_list.dart';
import 'widgets/detail_section_title.dart';
import 'widgets/description_display_box.dart';

class TaskDetailPage extends GetView<TaskDetailController> {
  const TaskDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StyleRepo.green,
      appBar: _buildAppBar(context),
      body: _buildBody(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) => AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back_ios, color: StyleRepo.white, size: 20),
      onPressed: () => Get.back(),
    ),
    title: Obx(
      () => Text(
        controller.isEditing.value ? "Edit Task" : "Task Details",
        style: Theme.of(context).textTheme.displayLarge,
      ),
    ),
    actions: [
      Obx(
        () => controller.isEditing.value
            ? const SizedBox.shrink()
            : IconButton(
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.white70,
                  size: 26,
                ),
                onPressed: controller.deleteTask,
              ),
      ),
      Obx(
        () => IconButton(
          icon: Icon(
            controller.isEditing.value ? Icons.close : Icons.edit_note,
            color: StyleRepo.white,
            size: 28,
          ),
          onPressed: controller.toggleEditMode,
        ),
      ),
      const Gap(10),
    ],
  );

  Widget _buildBody(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: Get.height * 0.87,
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
        decoration: const BoxDecoration(
          color: StyleRepo.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DetailSectionTitle("Task Details"),
                _buildTaskFields(context),

                const Gap(15),
                const SelectionSection(),

                const Gap(15),
                const DetailSectionTitle("Description"),
                _buildDescriptionSection(context),

                const Gap(20),
                _buildActionButtons(),
                const Gap(40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTaskFields(BuildContext context) {
    return Column(
      children: [
        Obx(
          () => FadeInDown(
            duration: const Duration(milliseconds: 400),
            child: CustomTextField(
              label: "Task Title",
              prefixIcon: Icons.edit,
              controller: controller.titleController,
              enabled: controller.isEditing.value,
              validator: Validator.notNull,
              maxLines: null,
              keyboardType: TextInputType.multiline,
            ),
          ),
        ),
        const Gap(15),
        Obx(
          () => FadeInDown(
            delay: const Duration(milliseconds: 100),
            child: AppDatePickerField(
              label: "Date",
              value: controller.formattedDate,
              enabled: controller.isEditing.value,
              onTap: () => controller.pickDate(Get.context!),
            ),
          ),
        ),
        const Gap(15),
        Obx(
          () => FadeInDown(
            delay: const Duration(milliseconds: 200),
            child: CustomTextField(
              label: "Duration",
              prefixIcon: Icons.timer_outlined,
              controller: controller.durationController,
              suffixText: "min",
              enabled: controller.isEditing.value,
              keyboardType: TextInputType.number,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection(BuildContext context) {
    return Obx(() {
      if (controller.isEditing.value) {
        return FadeInUp(
          child: CustomTextField(
            label: "Description",
            controller: controller.descController,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
            validator: Validator.notNull,
          ),
        );
      }
      return DescriptionDisplayBox(description: controller.task?.description);
    });
  }

  Widget _buildActionButtons() {
    return Obx(() {
      if (!controller.isEditing.value) return const SizedBox.shrink();
      return FadeInUp(
        duration: const Duration(milliseconds: 300),
        child: AppElevatedButton(
          text: "SAVE CHANGES",
          onPressed: controller.handleMainAction,
          backgroundColor: StyleRepo.green,
          borderRadius: 16,
        ),
      );
    });
  }
}
