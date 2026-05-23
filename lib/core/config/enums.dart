enum TaskPriority {
  high, medium ,low, none;

  String get label => switch (this) {
     none => "None",
    low => "Low",
    medium => "Medium",
    high => "High",   
   
  };
}

enum TaskStatus {
  pending, inProgress, done;

  String get label => switch (this) {
    pending => "Pending",
    inProgress => "In Progress",
    done => "Done",
  };
}

enum PomodoroStatus {
  work, shortBreak, longBreak;

  String get label => switch (this) {
    work => "Focus Time",
    shortBreak => "Short Break",
    longBreak => "Long Break",
  };
}

extension TaskStatusExt on TaskStatus {
  String get displayName => name.replaceAll(RegExp(r'(?=[A-Z])'), ' ').toUpperCase();
}