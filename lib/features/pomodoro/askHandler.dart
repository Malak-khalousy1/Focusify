import 'package:flutter_foreground_task/flutter_foreground_task.dart';

@pragma('vm:entry-point')
void startCallback() {
  FlutterForegroundTask.setTaskHandler(MyTaskHandler());
}
class MyTaskHandler extends TaskHandler {
  int _currentSeconds = 0;
  String _statusTitle = "";

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {}

  @override
  void onRepeatEvent(DateTime timestamp) {
    _updateNotification();
  }

  @override
  void onReceiveData(Object data) {
    if (data is int) {
      _currentSeconds = data;
    } else if (data is String) {
      _statusTitle = data;
    }
   
    _updateNotification();
  }

  void _updateNotification() async {
    FlutterForegroundTask.updateService(
     notificationTitle: _statusTitle.isEmpty ? "pomodoro_timer": _statusTitle,
      notificationText: formatTime(_currentSeconds),
    );
  }

  @override
  Future<void> onDestroy(DateTime timestamp, bool isUserAction) async {}

  String formatTime(int seconds) {
    int m = seconds ~/ 60;
    int s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}