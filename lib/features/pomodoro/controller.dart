import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import '../../../../core/config/enums.dart';
import '../../core/models/task_model.dart';
import '../app/home/home_controller.dart';
import '../app/home/widgets/task_selection_sheet.dart';
import '../tasks/controller.dart';
import 'askHandler.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart' as fgt;
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:permission_handler/permission_handler.dart';
import 'widgets/task_complete_dialog.dart';

class PomodoroController extends GetxController with WidgetsBindingObserver {
  final HomeController _homeController = Get.find<HomeController>();
  final TasksController _tasksController = Get.find<TasksController>();

  static const int _workSeconds = 25;
  static const int _shortBreakSeconds = 5;
  static const int _longBreakSeconds = 15;

  final RxInt seconds = _workSeconds.obs;
  final RxInt sessionCycleCount = 0.obs;
  final RxBool isRunning = false.obs;
  final Rx<PomodoroStatus> status = PomodoroStatus.work.obs;

  Timer? _timer;
  int get _currentMaxSeconds => switch (status.value) {
    PomodoroStatus.work => _workSeconds,
    PomodoroStatus.shortBreak => _shortBreakSeconds,
    PomodoroStatus.longBreak => _longBreakSeconds,
  };

  bool get isPausedManually =>
      !isRunning.value && seconds.value < _currentMaxSeconds;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    _requestNotificationPermission();
    _initForegroundTask();
    _restoreState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      _clearAllNotifications();
    }
  }

  void _clearAllNotifications() async {
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin.cancelAll();
  }

  void _handlePhaseTransition() {
    _timer?.cancel();
    isRunning.value = false;

    if (status.value == PomodoroStatus.work) {
      sessionCycleCount.value++;

      if (_homeController.selectedTask.value != null) {
        final currentTask = _homeController.selectedTask.value!;
        int newCompleted = (currentTask.completedCycles ?? 0) + 1;
        int target = currentTask.duration ?? 0;

        bool isDone = newCompleted >= target;

        final updatedTask = currentTask.copyWith(
          completedCycles: newCompleted,
          status: isDone ? TaskStatus.done : currentTask.status,
        );

        _homeController.selectedTask.value = updatedTask;
        _tasksController.updateTask(updatedTask);

        if (isDone) {
          _setBreakStatus();
          _resetTimerBasedOnStatus();
          _notifyEndPhase();
          _showSuccessUI(updatedTask);
          return;
        }
      }
      _setBreakStatus();
    } else {
      status.value = PomodoroStatus.work;
    }

    _resetTimerBasedOnStatus();
    _notifyEndPhase();
    startForegroundService();
    update();
  }

  void _setBreakStatus() {
    if (sessionCycleCount.value > 0 && sessionCycleCount.value % 4 == 0) {
      status.value = PomodoroStatus.longBreak;
    } else {
      status.value = PomodoroStatus.shortBreak;
    }
  }

  void _showSuccessUI(TaskModel task) {
    stopTimer();

    Get.dialog(
      barrierDismissible: false,
      TaskCompleteDialog(
        taskTitle: task.title,
        onSelectNewTask: () {
          Get.back();
          Get.bottomSheet(const TaskSelectionSheet(), isScrollControlled: true);
        },
        onIgnore: () {
          _homeController.selectedTask.value = null;
          Get.back();
        },
      ),
    );
  }

  void _startTimer() async {
    if (await Permission.scheduleExactAlarm.isDenied) {
      await openAppSettings();
      return;
    }

    if (status.value == PomodoroStatus.work &&
        _homeController.selectedTask.value != null) {
      final currentTask = _homeController.selectedTask.value!;

      if (currentTask.status == TaskStatus.pending) {
        final updatedTask = currentTask.copyWith(status: TaskStatus.inProgress);

        _homeController.selectedTask.value = updatedTask;
        _tasksController.updateTask(updatedTask);

        log("🔄 [Pomodoro] Task status updated to In Progress");
      }
    }
    isRunning.value = true;
    await startForegroundService();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds.value > 0) {
        seconds.value--;
        FlutterForegroundTask.sendDataToTask(seconds.value);

        update();
      } else {
        _handlePhaseTransition();
      }
    });
  }

  void toggleTimer() {
    if (isRunning.value) {
      _timer?.cancel();
      isRunning.value = false;
      FlutterForegroundTask.stopService();
    } else {
      _startTimer();
    }
    update();
  }

  void stopTimer() {
    _timer?.cancel();
    isRunning.value = false;
    FlutterForegroundTask.stopService();
    _resetTimerBasedOnStatus();
    update();
  }

  void skipPhase() => _handlePhaseTransition();

  void _resetTimerBasedOnStatus() {
    seconds.value = switch (status.value) {
      PomodoroStatus.work => _workSeconds,
      PomodoroStatus.shortBreak => _shortBreakSeconds,
      PomodoroStatus.longBreak => _longBreakSeconds,
    };
  }

  String get timeStr {
    int m = seconds.value ~/ 60;
    int s = seconds.value % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get progressPercent {
    int total = (status.value == PomodoroStatus.work)
        ? _workSeconds
        : (status.value == PomodoroStatus.shortBreak)
        ? _shortBreakSeconds
        : _longBreakSeconds;
    return ((total - seconds.value) / total).clamp(0.0, 1.0);
  }

  Future<void> startForegroundService() async {
    String statusText = status.value == PomodoroStatus.work
        ? "Focus Time 🧠"
        : "Break Time ☕";

    if (!(await FlutterForegroundTask.isRunningService)) {
      await FlutterForegroundTask.startService(
        notificationTitle: statusText,
        notificationText: formatTime(seconds.value),
        callback: startCallback,
      );
      await Future.delayed(const Duration(milliseconds: 500));
    } else {
      FlutterForegroundTask.updateService(
        notificationTitle: statusText,
        notificationText: formatTime(seconds.value),
      );
    }

    FlutterForegroundTask.sendDataToTask(statusText);
    FlutterForegroundTask.sendDataToTask(seconds.value);
  }

  void _notifyEndPhase() async {
    final plugin = FlutterLocalNotificationsPlugin();
    await plugin.show(
      id: 101,
      title: "Time's Up!",
      body: status.value == PomodoroStatus.work
          ? "Let's get back to work!"
          : "Enjoy your break!",
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'end_phase_channel',
          'تنبيهات الانتهاء',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
      ),
    );
  }

  void _initForegroundTask() {
    fgt.FlutterForegroundTask.init(
      androidNotificationOptions: fgt.AndroidNotificationOptions(
        channelId: 'pomodoro_foreground_channel',
        channelName: 'Pomodoro Timer',
        channelImportance: fgt.NotificationChannelImportance.MAX,
        priority: fgt.NotificationPriority.HIGH,
        showWhen: true,
      ),
      iosNotificationOptions: const fgt.IOSNotificationOptions(),
      foregroundTaskOptions: fgt.ForegroundTaskOptions(
        eventAction: fgt.ForegroundTaskEventAction.repeat(1000),
        autoRunOnBoot: true,
        allowWakeLock: true,
      ),
    );
  }

  void _restoreState() {}
  void _requestNotificationPermission() async {
    await FlutterLocalNotificationsPlugin()
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  String formatTime(int seconds) => timeStr;

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.onClose();
  }
}
