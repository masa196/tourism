import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_controller.dart';
import 'package:get/get.dart';


class GetReserveBinding implements Bindings {
  @override
  void dependencies() {
    print('eBinding is being called');
    Get.lazyPut<AllReserveController>(() => AllReserveController());
  }
}
