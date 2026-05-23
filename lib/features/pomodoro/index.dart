import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/pomodoro_timer_card.dart';
import 'controller.dart';


class PomodoroView extends GetView<PomodoroController> {
  const PomodoroView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: PomodoroTimerCard(timer: controller),
      ),
    );
  }
}