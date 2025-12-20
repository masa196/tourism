import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';
import 'package:get/get.dart';
import '../splash/native_service/secure_storage.dart';
import 'Trips_model.dart';
import 'trips_service.dart';

class TripController extends GetxController {
    var tripsList = <Trips>[].obs;
  late SecureStorage storage = SecureStorage();
  TripsService service = TripsService();
  String? token;
  var isLoading = true.obs;
  final FavoriteTripController favoriteresController = Get.find<FavoriteTripController>();

  @override
  void onInit() {
    super.onInit();
    fetchTrips();
  }

  Future<void> fetchTrips() async {
    isLoading(true); // Show loading indicator
    token = await storage.read('token');
    if (token != null) {
      var fetchedTrips = await service.getTrips(token!);
      tripsList.assignAll(fetchedTrips);

      // تحديث حالة المفضلة
      for (var trip in tripsList) {
        favoriteresController.isFavoritetripMap[trip.id] = trip.isFavorite;
      }

      // Initially display all trips
    }
    isLoading(false); // Hide loading indicator
  }

  void addTrip(Trips trip) {
    // Add trip locally
    tripsList.add(trip);
  }

  void deleteTrip(String tripId) {
    // Delete trip locally
    tripsList.removeWhere((trip) => trip.id == tripId);
  }
}
