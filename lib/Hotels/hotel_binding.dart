import 'package:flutter_application_1/Hotels/hotel_controller.dart';
import 'package:get/get.dart';


class HotelBinding implements Bindings {
  @override
  void dependencies() {
    print('HotelBinding is being called');
    Get.lazyPut<HotelController>(() => HotelController());
  }
}
