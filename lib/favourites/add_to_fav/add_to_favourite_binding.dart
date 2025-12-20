import 'package:flutter_application_1/Hotels/hotel_controller.dart';
import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';
import 'package:flutter_application_1/favourites/remove_from_fav/remove_from_fav_controller.dart';
import 'package:get/get.dart';


// class AddFavBinding implements Bindings {
//   @override
//   void dependencies() {
//     print('addto fav is being called');
//     Get.lazyPut<FavoriteController>(() => FavoriteController());
//   }
// }
class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(FavoriteController());
        Get.put(FavoriteTripController());
    Get.put(FavoriteRestController());

    Get.put(RemoveFavoriteController());
  }
}
