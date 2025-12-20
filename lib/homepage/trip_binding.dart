import 'package:get/get.dart';
import 'trip_controller.dart';

class TripBinding implements Bindings {
  @override
  void dependencies() {
    print('HomeBinding is being called');
    Get.lazyPut<TripController>(() => TripController());
  }
}
