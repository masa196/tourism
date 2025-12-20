
import 'package:flutter_application_1/Resturants/rest_model.dart';
import 'package:flutter_application_1/Resturants/rest_service.dart';
import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';
import 'package:get/get.dart';
import '../splash/native_service/secure_storage.dart';


class RestController extends GetxController {
  var allRest = <Rest>[].obs;
  var searchResults = <Rest>[].obs;
  late SecureStorage storage = SecureStorage();
  RestService service = RestService();
  String? token;
  var isLoading = true.obs;
  var searchQuery = ''.obs;
  final FavoriteRestController favoriteresController = Get.find<FavoriteRestController>();

  @override
  void onInit() {
    super.onInit();
    loadAllRest();
    ever(searchQuery, (_) => filterRest());
  }

  Future<void> loadAllRest() async {
    isLoading(true);
    String? token = await storage.read('token');
    if (token != null) {
      allRest.value = await service.searchRest(token, '');
      searchResults.value = allRest; 
       for (var rest in allRest) {
        favoriteresController.isFavoriterestMap[rest.id] = rest.isFavorite;
      }// Initially display all hotels
    }
    isLoading(false);
  }

  void filterRest() {
    if (searchQuery.value.isEmpty) {
      searchResults.value = allRest;
    } else {
      searchResults.value = allRest.where((rest) {
        final query = searchQuery.value.toLowerCase();
        return rest.name.toLowerCase().contains(query) ||
            rest.location.toLowerCase().contains(query) ||
            rest.type.toLowerCase().contains(query) ;
      }).toList();
    }
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }
}



