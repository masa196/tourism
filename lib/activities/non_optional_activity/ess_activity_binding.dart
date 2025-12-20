import 'package:flutter_application_1/activities/non_optional_activity/ess_activity_controller.dart';
import 'package:get/get.dart';

class EssActivityBinding implements Bindings {
  @override
  void dependencies() {
    print('EssActivityBinding is being called');
    Get.lazyPut<EssActivityController>(() => EssActivityController());
  }
}
