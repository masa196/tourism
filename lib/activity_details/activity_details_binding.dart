import 'package:flutter_application_1/activity_details/activity_details_controller.dart';
import 'package:get/get.dart';

class ActivityDetailsBinding implements Bindings {
  @override
  void dependencies() {
    print('ActivityDetailsBinding is being called');
    Get.lazyPut<ActivityDetailsController>(() => ActivityDetailsController());
  }
}
