import 'package:get/get.dart';

import '../../../core/config/enums.dart';
import '../../../core/models/task_model.dart';
import '../../../core/routes/routes.dart';
import '../../../core/services/state_management/obs.dart';
import '../../pomodoro/controller.dart';
import '../../tasks/controller.dart';
import '../main/controller.dart';
import '../main/models/destinations.dart';

class HomeController extends GetxController {
  final TasksController _tasksController = Get.find<TasksController>();
  Obs<List<TaskModel>> get tasksObs => _tasksController.tasksObs;

  final selectedFilter = "Day".obs;
  final selectedTask = Rxn<TaskModel>();

  List<TaskModel> get filteredTasks {
    final List<TaskModel> allTasks = tasksObs.data ?? [];

    final activeTasksWithDuration = allTasks.where((task) {
      final isNotDone = task.status != TaskStatus.done;

      final hasDuration = task.duration != null && task.duration! > 0;

      return isNotDone && hasDuration;
    }).toList();

    return filterTasksByTime(activeTasksWithDuration, selectedFilter.value);
  }

  List<TaskModel> filterTasksByTime(List<TaskModel> tasks, String filter) {
    final now = DateTime.now();

    if (filter == "Day") {
      return tasks
          .where(
            (task) =>
                task.date != null &&
                task.date!.year == now.year &&
                task.date!.month == now.month &&
                task.date!.day == now.day,
          )
          .toList();
    }

    if (filter == "Week") {
      final weekAgo = now.subtract(const Duration(days: 7));
      return tasks
          .where((task) => task.date != null && task.date!.isAfter(weekAgo))
          .toList();
    }

    return tasks;
  }

  Future<void> refreshHome() async {
    _tasksController.loadTasks();
  }

  @override
  void onInit() {
    super.onInit();

    ever(_tasksController.tasksObs.data.obs, (_) {
      update();
    });
  }

  void startFocusingOnTask(TaskModel task) {
    if (Get.isBottomSheetOpen ?? false) Get.back();

    selectedTask.value = task;
    final pomodoroCtrl = Get.find<PomodoroController>();

    if (!pomodoroCtrl.isRunning.value) {
      pomodoroCtrl.toggleTimer();
    }

    try {
      final mainPageController = Get.find<MainPageController>();
      mainPageController.destination.value = HomeDestination.home;
    } catch (e) {
      if (Get.currentRoute != Pages.home.value) {
        Get.back();
      }
    }
  }
}
