import 'package:get/get.dart';
import 'splash_controller.dart';

class SplashBinding implements Bindings {
  @override
  void dependencies() {
    print('SplashBinding is being called');
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
