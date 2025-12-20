import 'package:flutter_application_1/homepage/trip_model_search.dart';
import 'package:flutter_application_1/search/serch_service.dart';
import 'package:get/get.dart';
import '../splash/native_service/secure_storage.dart';

class SearchController1 extends GetxController {
  var allTrips = <TripsS>[].obs; // حفظ جميع الرحلات
  var searchResults = <TripsS>[].obs;
  late SecureStorage storage = SecureStorage();
  SearchService searchService = SearchService();
  var isLoading = true.obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadAllTrips();
    ever(searchQuery, (_) => filterTrips());
  }

  Future<void> loadAllTrips() async {
    isLoading(true);
    String? token = await storage.read('token');
    if (token != null) {
      allTrips.value = await searchService.searchTrips(token, ''); // جلب جميع الرحلات
      searchResults.value = allTrips; // عرض جميع الرحلات مبدئياً
    }
    isLoading(false);
  }

  void filterTrips() {
    if (searchQuery.value.isEmpty) {
      searchResults.value = allTrips;
    } else {
      searchResults.value = allTrips.where((trip) {
        final query = searchQuery.value.toLowerCase();
        return trip.flightName.toLowerCase().contains(query) ||
            trip.location.toLowerCase().contains(query) ||
            trip.priceNonOptionalActivities.toString().contains(query);
      }).toList();
    }
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }
}
