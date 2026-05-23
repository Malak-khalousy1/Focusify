import 'package:flutter/material.dart';

import '../config/enums.dart';
import 'task_model.dart';

extension TaskModelExtension on TaskModel {
  Color get priorityColor {
    switch (priority) {
      case TaskPriority.high: return Colors.redAccent;
      case TaskPriority.medium: return Colors.orangeAccent;
      case TaskPriority.low: return Colors.blueAccent;
      default: return Colors.grey;
    }
  }

  Color get statusColor {
    switch (status) {
      case TaskStatus.done: return Colors.green;
      case TaskStatus.inProgress: return Colors.blueAccent;
      default: return Colors.grey;
    }
  }
}