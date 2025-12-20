import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_service.dart';
import 'package:flutter_application_1/favourites/remove_from_fav/remove_from_fav_service.dart';
import 'package:get/get.dart';
class FavoriteController extends GetxController {
  final FavoriteService favoriteService = FavoriteService();
  var isFavoriteMap = <int, bool>{}.obs;

  Future<void> toggleFavorite(String type, int id) async {
    bool result = await favoriteService.addToFavorites(type, id);
    if (result) {
      isFavoriteMap[id] ??= false; // إعطاء قيمة افتراضية إذا كان المفتاح غير موجود
      isFavoriteMap[id] = !isFavoriteMap[id]!;
      print('Item added to favorites');
    } else {
      print('Failed to add item to favorites');
      Get.snackbar(
        'Error',
        'Failed to add item to favorites',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  bool isFavorite(int id) {
    return isFavoriteMap[id] ?? false;
  }
}
class FavoriteRestController extends GetxController {
  final FavoriteService favoriteService = FavoriteService();
  var isFavoriterestMap = <int, bool>{}.obs;

  Future<void> toggleFavorite(String type, int id) async {
    bool result = await favoriteService.addToFavorites(type, id);
    if (result) {
      isFavoriterestMap[id] ??= false; // إعطاء قيمة افتراضية إذا كان المفتاح غير موجود
      isFavoriterestMap[id] = !isFavoriterestMap[id]!;
      print('Item added to favorites');
    } else {
      print('Failed to add item to favorites');
      Get.snackbar(
        'Error',
        'Failed to add item to favorites',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  bool isrestFavorite(int id) {
    return isFavoriterestMap[id] ?? false;
  }
}
class FavoriteTripController extends GetxController {
  final FavoriteService favoriteService = FavoriteService();
  var isFavoritetripMap = <int, bool>{}.obs;

  Future<void> toggleFavorite(String type, int id) async {
    bool result = await favoriteService.addToFavorites(type, id);
    if (result) {
      isFavoritetripMap[id] ??= false; // إعطاء قيمة افتراضية إذا كان المفتاح غير موجود
      isFavoritetripMap[id] = !isFavoritetripMap[id]!;
      print('Item added to favorites');
    } else {
      print('Failed to add item to favorites');
      Get.snackbar(
        'Error',
        'Failed to add item to favorites',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  bool istripFavorite(int id) {
    return isFavoritetripMap[id] ?? false;
  }
}