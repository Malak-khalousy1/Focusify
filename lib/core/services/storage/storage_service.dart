// core/services/storage/storage_service.dart
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../constants/constants.dart';
import '../../models/task_model.dart';


class StorageService extends GetxService {
  static StorageService get to => Get.find();
  
  late GetStorage _box;

  Future<StorageService> init() async {
    await GetStorage.init(kStorageName); 
    _box = GetStorage(kStorageName);
    return this;
  }

  Future<void> saveTasks(List<TaskModel> tasks) async {
    await _box.write(kTasksKey, tasks.map((e) => e.toJson()).toList());
  }

  List<TaskModel> readTasks() {
    final List<dynamic>? data = _box.read(kTasksKey);
    return data?.map((e) => TaskModel.fromJson(e)).toList() ?? [];
  }
}