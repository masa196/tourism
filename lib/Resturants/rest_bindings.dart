import 'package:flutter_application_1/Hotels/hotel_controller.dart';
import 'package:flutter_application_1/Resturants/rest_controller.dart';
import 'package:get/get.dart';


class RestBinding implements Bindings {
  @override
  void dependencies() {
    print('RestBinding is being called');
    Get.lazyPut<RestController>(() => RestController());
  }
}

