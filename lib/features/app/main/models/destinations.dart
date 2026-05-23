import 'package:flutter/material.dart';

enum HomeDestination {
  tasks,     
  home,      
  reports;   

  IconData get icon => switch (this) {
    tasks => Icons.task_alt_rounded,
    home => Icons.timer,
    reports => Icons.analytics_outlined,
  };
}