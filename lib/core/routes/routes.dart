import 'package:get/get.dart';
import 'package:shoop_app_firebase/features/app/main/index.dart';
import 'package:shoop_app_firebase/features/app/splash/index.dart';
import '../../features/app/home/index.dart';
import '../../features/app/home/binding.dart';
import '../../features/tasks/add_task/index.dart';
import '../../features/tasks/add_task/binding.dart';
import '../../features/tasks/task_details/index.dart';
import '../../features/tasks/task_details/binding.dart';

abstract class AppRouting {
  
  static GetPage initialRoute = GetPage(name: "/", page: () => const SplashPage());

  static List<GetPage> pages = [
    initialRoute,
    ...Pages.values.map((page) => page.getPage),
  ];

}

enum Pages {
  main,
  home,
  addTask,
  //editTask,
  taskDetails;

  String get value => "/$name";

  GetPage get getPage => switch (this) {
    main => GetPage(
        name: value,
        page: () => const MainPage(), 
        binding: HomeBinding(), 
      ),
    home => GetPage(
        name: value,
        page: () => const HomePage(),
        binding: HomeBinding(),
      ),
    addTask => GetPage(
        name: value,
        page: () =>  AddTaskPage(),
        binding: AddTaskBinding(),
      ),
    // editTask => GetPage(
    //     name: value,
    //     page: () => const EditTaskPage(),
    //     binding: EditTaskBinding(),
    //   ),
    taskDetails => GetPage(
        name: value,
        page: () =>  const TaskDetailPage(),
        binding: TaskDetailBinding(),
      ),
  };
}

