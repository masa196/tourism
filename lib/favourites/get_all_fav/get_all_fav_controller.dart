import 'package:flutter_application_1/favourites/get_all_fav/get_all_fav_model.dart';
import 'package:flutter_application_1/favourites/get_all_fav/get_all_fav_service.dart';
import 'package:get/get.dart';


class AllFavoritesController extends GetxController {
  var isLoading = true.obs;
  var favoriteList = <FavoriteItem>[].obs;

  @override
  void onInit() {
    fetchFavorites();
    super.onInit();
  }

 void fetchFavorites() async {
  try {
    isLoading(true);
    var favorites = await ApiService().getFavorites();
    favoriteList.value = favorites ?? []; // تأكد من تعيين قائمة فارغة إذا كانت null
  } finally {
    isLoading(false);
  }
}
}
