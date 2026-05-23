import '../../pomodoro/controller.dart';
import 'home_controller.dart';
import '../../../../core/style/repo.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'widgets/home_header.dart';
import '../../pomodoro/widgets/pomodoro_timer_card.dart';
import 'widgets/select_task_dropdown.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: StyleRepo.white,
      body: Stack(
        children: [
          Container(
            height: Get.height * 0.5,
            decoration: const BoxDecoration(
              color: StyleRepo.green,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const Gap(15),
                const HomeHeader(),
                const Gap(40),
                const SelectTaskDropdown(),
                const Gap(65),
                Expanded(
                  child: SingleChildScrollView(
                    child: GetBuilder<PomodoroController>(
                      builder: (logic) {
                        return PomodoroTimerCard(timer: logic);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
