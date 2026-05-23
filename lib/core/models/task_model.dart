import '../config/enums.dart';

class TaskModel {
  final String id;
  final String title;      
  final String description;
  final TaskPriority priority; 
  final TaskStatus status;     
  final DateTime? date;         
  final int? duration;   
  final int? completedCycles;    

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    this.priority = TaskPriority.none,
    this.status = TaskStatus.pending,
    this.date,
    this.duration,
    this.completedCycles = 0, 
  });

  TaskModel copyWith({
    String? title,
    String? description,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? date,
    int? duration,
    int? completedCycles,
  }) {
    return TaskModel(
      id: this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      date: date ?? this.date,
      duration: duration ?? this.duration,
      completedCycles: completedCycles ?? this.completedCycles,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'priority': priority.name,
        'status': status.name,
        'date': date?.toIso8601String(),
        'duration': duration,
        'completedCycles': completedCycles,
      };

  factory TaskModel.fromJson(Map<String, dynamic> json) => TaskModel(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        priority: TaskPriority.values.byName(json['priority'] ?? 'none'),
        status: TaskStatus.values.byName(json['status'] ?? 'pending'),
        date: json['date'] != null ? DateTime.parse(json['date']) : null,
       duration: json['duration'] != null ? json['duration'] as int : null,
       completedCycles: json['completedCycles'] as int? ?? 0,
      );


        Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'priority': priority.index, 
        'status': status.index,
        'date': date?.millisecondsSinceEpoch,
        'duration': duration,
        'completedCycles': completedCycles,
      };

 
  factory TaskModel.fromMap(Map<String, dynamic> map) => TaskModel(
        id: map['id'],
        title: map['title'],
        description: map['description'],
        priority: TaskPriority.values[map['priority'] ?? 0],
        status: TaskStatus.values[map['status'] ?? 0],
        date: map['date'] != null
            ? DateTime.fromMillisecondsSinceEpoch(map['date'])
            : null,
        duration: map['duration'],
        completedCycles: map['completedCycles'] ?? 0,
      );


}

