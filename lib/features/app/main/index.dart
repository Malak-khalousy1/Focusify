import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shoop_app_firebase/core/style/repo.dart';
import 'package:shoop_app_firebase/features/app/home/index.dart';
import 'package:shoop_app_firebase/features/app/main/controller.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../pomodoro/controller.dart';
import '../../tasks/index.dart';
import 'models/destinations.dart';
import 'widgets/nav_bar.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mainController = Get.put(MainPageController());

    final pomodoroController = Get.find<PomodoroController>();

    return Obx(
      () => PopScope(
        canPop: !pomodoroController.isRunning.value,
        onPopInvoked: (didPop) {
          if (!didPop) {
            AppSnackbar.warning(
              title: "Timer is Active",
              message:
                  "Please use the Home button to exit to ensure the countdown continues.",
            );
          }

        },
        child: Scaffold(
          extendBody: true,
          bottomNavigationBar: BottomNavBar(),
          body: switch (mainController.destination.value) {
            HomeDestination.home => HomePage(),
            HomeDestination.tasks => TasksPage(),
            HomeDestination.reports => Container(color: StyleRepo.green),
            _ => Container(color: Colors.green),
          },
        ),
      ),
    );
  }
}
