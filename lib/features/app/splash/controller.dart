import 'package:get/get.dart';
import 'package:shoop_app_firebase/core/config/app_builder.dart';

class SplashPageController extends GetxController {
  Future<void> init() async {
    await Get.put(AppBuilder()).init();
  }

  @override
  void onInit() {
    init();
    super.onInit();
  }
}
