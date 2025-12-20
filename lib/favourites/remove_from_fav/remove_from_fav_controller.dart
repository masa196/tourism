import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_service.dart';
import 'package:flutter_application_1/favourites/remove_from_fav/remove_from_fav_service.dart';
import 'package:get/get.dart';
class RemoveFavoriteController extends GetxController {
  final FavoriteremoveService favoriteService = FavoriteremoveService();
  var isFavoriteMap = <int, bool>{}.obs;

  Future<void> toggleFavorite(String type, int id) async {
    bool result = await favoriteService.removeFavorites(type, id);
    if (result) {
isFavoriteMap[id] ??= false;  // إعطاء قيمة افتراضية إذا كان المفتاح غير موجود
      isFavoriteMap[id] = !isFavoriteMap[id]!;
            print('Removed from favorites');
    } else {
      print('Failed to remove item from favorites');
      Get.snackbar(
        'Error',
        'Failed to remove item from favorites',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  bool isFavorite(int id) {
    return isFavoriteMap[id] ?? false;
  }
}