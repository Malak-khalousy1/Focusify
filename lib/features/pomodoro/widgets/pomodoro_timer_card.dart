import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import '../../../core/style/repo.dart';
import '../../../core/config/enums.dart';
import '../controller.dart';


class PomodoroTimerCard extends StatelessWidget {
  final PomodoroController timer;
  const PomodoroTimerCard({super.key, required this.timer});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TimerDisplay(timer: timer),
        const Gap(40),
        Obx(() {
         if (timer.isPausedManually) return _buildPausedRow();
          if (timer.isRunning.value) return _RunningButton(onTap: timer.toggleTimer);
          return _StartButton(status: timer.status.value, onTap: timer.toggleTimer);
        }),
        const Gap(20),
        _SkipBreakButton(timer: timer),
      ],
    );
  }

  Widget _buildPausedRow() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ActionButton(label: "Stop", icon: Icons.stop, color: Colors.red.withOpacity(0.1), textColor: Colors.red, onTap: timer.stopTimer, isSmall: true),
          const Gap(15),
          _ActionButton(label: "Continue", icon: Icons.play_arrow, color: StyleRepo.green, textColor: Colors.white, onTap: timer.toggleTimer, isSmall: true),
        ],
      );
}


class _TimerDisplay extends StatelessWidget {
  final PomodoroController timer;
  const _TimerDisplay({required this.timer});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 260, height: 260,
          decoration: const BoxDecoration(
            color: Colors.white, shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 25, offset: Offset(0, 10))],
          ),
        ),
        SizedBox(
          width: 235, height: 235,
          child: Obx(() => CircularProgressIndicator(
                value: timer.progressPercent,
                strokeWidth: 12,
                backgroundColor: StyleRepo.grey.withOpacity(0.08),
                color: StyleRepo.green,
                strokeCap: StrokeCap.round,
              )),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => Text(timer.timeStr, style: const TextStyle(fontSize: 58, fontWeight: FontWeight.bold, letterSpacing: -2))),
            Obx(() => Text(timer.status.value == PomodoroStatus.work ? "Focus" : "Break",
                style: TextStyle(color: StyleRepo.grey.withOpacity(0.6), fontWeight: FontWeight.w600, fontSize: 16))),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  final bool isSmall;
  final bool hasBorder;

  const _ActionButton({required this.label, required this.icon, required this.color, required this.textColor, required this.onTap, this.isSmall = false, this.hasBorder = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: isSmall ? 35 : 50, vertical: 15),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          border: hasBorder ? Border.all(color: StyleRepo.green.withOpacity(0.5)) : null,
          boxShadow: color == StyleRepo.green ? [BoxShadow(color: color.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: textColor),
            const Gap(8),
            Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class _StartButton extends StatelessWidget {
  final PomodoroStatus status;
  final VoidCallback onTap;
  const _StartButton({required this.status, required this.onTap});

  @override
  Widget build(BuildContext context) {
    String label = status == PomodoroStatus.work ? "Start to Focus" : "Start Break";
    return _ActionButton(label: label, icon: Icons.play_arrow_rounded, color: StyleRepo.green, textColor: Colors.white, onTap: onTap);
  }
}

class _RunningButton extends StatelessWidget {
  final VoidCallback onTap;
  const _RunningButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return _ActionButton(label: "Pause", icon: Icons.pause_rounded, color: StyleRepo.green.withOpacity(0.15), textColor: StyleRepo.green, onTap: onTap, hasBorder: true);
  }
}

class _SkipBreakButton extends StatelessWidget {
  final PomodoroController timer;
  const _SkipBreakButton({required this.timer});

  @override
  Widget build(BuildContext context) {
    return Obx(() => timer.status.value != PomodoroStatus.work && !timer.isRunning.value
        ? TextButton(onPressed: timer.skipPhase, child: const Text("Skip Break", style: TextStyle(color: StyleRepo.grey)))
        : const SizedBox.shrink());
  }
}