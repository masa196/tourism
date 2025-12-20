import 'package:flutter_application_1/Hotels/hotel_model.dart';
import 'package:get/get.dart';
import '../splash/native_service/secure_storage.dart';
import 'Hotel_service.dart';
import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';

class HotelController extends GetxController {
  var allhotels = <Hotels>[].obs;
  var searchResults = <Hotels>[].obs;
  late SecureStorage storage = SecureStorage();
  HotelService service = HotelService();
  String? token;
  var isLoading = true.obs;
  var searchQuery = ''.obs;
  final FavoriteController favoriteController = Get.find<FavoriteController>();

  @override
  void onInit() {
    super.onInit();
    loadAllHotels();
    ever(searchQuery, (_) => filterHotels());
  }

  Future<void> loadAllHotels() async {
    isLoading(true);
    String? token = await storage.read('token');
    if (token != null) {
      allhotels.value = await service.searchHotels(token, '');
      searchResults.value = allhotels; // Initially display all hotels
      
      // تحديث حالة المفضلة
      for (var hotel in allhotels) {
        favoriteController.isFavoriteMap[hotel.id] = hotel.isFavorite;
      }
    }
    isLoading(false);
  }

  void filterHotels() {
    if (searchQuery.value.isEmpty) {
      searchResults.value = allhotels;
    } else {
      searchResults.value = allhotels.where((hotel) {
        final query = searchQuery.value.toLowerCase();
        return hotel.name.toLowerCase().contains(query) ||
            hotel.location.toLowerCase().contains(query) ||
            hotel.rating.toString().contains(query);
      }).toList();
    }
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }
}


