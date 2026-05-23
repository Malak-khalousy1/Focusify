import 'package:get/get.dart';
import 'models/destinations.dart';

class MainPageController extends GetxController{
  Rx<HomeDestination> destination = HomeDestination.home.obs;
}
