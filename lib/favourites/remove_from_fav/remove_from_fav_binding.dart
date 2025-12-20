import 'package:flutter_application_1/Hotels/hotel_controller.dart';
import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';
import 'package:flutter_application_1/favourites/remove_from_fav/remove_from_fav_controller.dart';
import 'package:get/get.dart';


class RemoveFavBinding implements Bindings {
  @override
  void dependencies() {
    print('remove fav is being called');
    Get.lazyPut<RemoveFavoriteController>(() => RemoveFavoriteController());
  }
}
