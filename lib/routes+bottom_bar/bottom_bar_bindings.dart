import 'package:flutter_application_1/routes+bottom_bar/bottom_bar_controller.dart';
import 'package:get/get.dart';

class BottomBarBinding implements Bindings {
  @override
  void dependencies() {
    print('BottomBarinding is being called');
    Get.lazyPut<BottomBarController>(() => BottomBarController());
  }
}
