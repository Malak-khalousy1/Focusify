import 'package:get/get.dart';
import 'controller.dart';

class PomodoroBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PomodoroController(), permanent: true);
  }
}