import 'dart:developer';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../features/tasks/controller.dart';
import '../routes/routes.dart';
import '../services/local_notification/notification_service.dart';
import '../services/storage/storage_service.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class AppBuilder extends GetxService {
  Future<void> init() async {
    log("[AppBuilder] Background initialization started...");

    try {
      await GetStorage.init();
      await Get.putAsync(() => StorageService().init());
      await Future.wait([_setupTimezone(), NotificationService.init()]);

      Get.put(TasksController(), permanent: true);
      await Get.find<TasksController>().loadTasks();

      log("[AppBuilder] All systems ready. Navigating to Main...");

      await Future.delayed(const Duration(milliseconds: 500));
      Get.offAllNamed(Pages.main.value);
    } catch (e) {
      log("[AppBuilder] Runtime error: $e");
      Get.offAllNamed(Pages.main.value);
    }
  }

  Future<void> _setupTimezone() async {
    tz.initializeTimeZones();

    try {
      var timezoneInfo = await FlutterTimezone.getLocalTimezone();
      String rawString = timezoneInfo.toString();
      RegExp exp = RegExp(r'\(([^,]+)');
      Match? match = exp.firstMatch(rawString);

      String locationName;
      if (match != null && match.group(1) != null) {
        locationName = match.group(1)!.trim();
      } else {
        locationName = rawString;
      }
      tz.setLocalLocation(tz.getLocation(locationName));
      log("[AppBuilder] Confirmed Timezone: $locationName");
    } catch (e) {
      log("[AppBuilder] Timezone setup failed, defaulting to UTC: $e");

      tz.setLocalLocation(tz.UTC);
    }
  }
}
