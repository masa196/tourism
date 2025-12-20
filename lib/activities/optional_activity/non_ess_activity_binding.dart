import 'package:get/get.dart';

import 'non_ess_activity_controller.dart';

class NonEssActivityBinding implements Bindings {
  @override
  void dependencies() {
    print('NonEssActivityBinding is being called');
    Get.lazyPut<NonEssActivityController>(() => NonEssActivityController());
  }
}
