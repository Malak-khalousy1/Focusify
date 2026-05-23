import 'package:get/get.dart';
import 'controller.dart';

class TaskDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TaskDetailController());
  }
}