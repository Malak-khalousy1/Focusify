import 'package:get/get.dart';
import 'package:shoop_app_firebase/core/config/enums.dart';
import 'package:uuid/uuid.dart';
import '../../../core/models/task_model.dart';
import '../../../core/services/storage/storage_service.dart';
import '../../../core/services/state_management/obs.dart';
import '../../../core/services/state_management/variable_status.dart';

class TasksController extends GetxController {
  final StorageService _storage = StorageService.to;

  final tasksObs = Obs<List<TaskModel>>([]);
  final selectedFilter = "All".obs;

  @override
  void onInit() {
    loadTasks();
    super.onInit();
  }

  List<TaskModel> get filteredTasks {
    final allTasks = tasksObs.data ?? [];
    return _applyFilter(allTasks, selectedFilter.value);
  }

  Future<void> loadTasks() async {
    tasksObs.status = VariableStatus.loading;
    try {
      tasksObs.data = _storage.readTasks();
    } catch (e) {
      tasksObs.error = e.toString();
    }
  }

  Future<void> toggleTaskCompletion(TaskModel task) async {
    await updateTask(
      task.copyWith(
        status: task.status == TaskStatus.done
            ? TaskStatus.pending
            : TaskStatus.done,
      ),
    );
  }

  Future<void> createAndAddTask({
    required String title,
    required String description,
    required TaskPriority priority,
    required TaskStatus status,
    DateTime? date,
    String? durationStr,
  }) async {
    final newTask = TaskModel(
      id: const Uuid().v4(),
      title: title.trim(),
      description: description.trim(),
      priority: priority,
      status: status,
      date: date,
      duration: _parseDuration(durationStr),
    );

    tasksObs.data = [...(tasksObs.data ?? []), newTask];
    await _saveToStorage();
  }

  Future<void> updateTask(TaskModel updatedTask) async {
    final index =
        tasksObs.data?.indexWhere((t) => t.id == updatedTask.id) ?? -1;
    if (index != -1) {
      tasksObs.data![index] = updatedTask;
      await _saveToStorage();
    }
  }

  Future<void> deleteTask(String id) async {
    tasksObs.data?.removeWhere((task) => task.id == id);
    await _saveToStorage();
  }

  List<TaskModel> _applyFilter(List<TaskModel> tasks, String filter) {
    final now = DateTime.now();

    switch (filter) {
      case "Day":
        return tasks.where((t) => _isSameDay(t.date, now)).toList();
      case "Week":
        final weekAgo = now.subtract(const Duration(days: 7));
        return tasks
            .where((t) => t.date != null && t.date!.isAfter(weekAgo))
            .toList();
      default:
        return tasks;
    }
  }

  bool _isSameDay(DateTime? date1, DateTime date2) {
    if (date1 == null) return false;
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Future<void> _saveToStorage() async {
    await _storage.saveTasks(tasksObs.data ?? []);
    tasksObs.refresh();
  }

  int? _parseDuration(String? str) {
    if (str == null || str.trim().isEmpty) return null;
    return int.tryParse(str.trim());
  }

  Future<void> updateExistingTask({
    required TaskModel originalTask,
    String? title,
    String? description,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? date,
    String? durationStr,
  }) async {
    final updatedTask = originalTask.copyWith(
      title: title?.trim(),
      description: description?.trim(),
      priority: priority,
      status: status,
      date: date,
      duration: _parseDuration(durationStr),
    );

    await updateTask(updatedTask);
  }
}
