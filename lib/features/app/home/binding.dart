import 'package:get/get.dart';
import '../../pomodoro/controller.dart';
import 'home_controller.dart';
import '../../tasks/controller.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(TasksController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(PomodoroController(), permanent: true); 
  }
}
