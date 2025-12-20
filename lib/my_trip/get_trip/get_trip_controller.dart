// controllers/trip_controller.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_model.dart';
import 'package:flutter_application_1/my_trip/get_trip/get_trip_model.dart';
import 'package:flutter_application_1/my_trip/get_trip/get_trip_service.dart';
import 'package:flutter_application_1/my_trip/store_trip/store_trip_service.dart';
import 'package:get/get.dart';

class GetTripController extends GetxController {
  final GetTripService _tripService = GetTripService();
  var trips = <GetTrip>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTrips();
  }

  void fetchTrips() async {
    isLoading(true);
    try {
      var fetchedTrips = await _tripService.fetchTrips();
      trips.assignAll(fetchedTrips);
    } catch (e) {
      print("Error fetching trips: $e");
    } finally {
      isLoading(false);
    }
  }

  void deleteTrip(int tripId) async {
    try {
      await _tripService.deleteTrip(tripId);
      trips.removeWhere((trip) => trip.id == tripId);
    } catch (e) {
      print("Error deleting trip: $e");
    }
  }

  void updateTrip(int tripId, String name, String description, int flightDuration, String flightDate) async {
    isLoading(true);
    try {
      await _tripService.updateTrip(tripId, name, description, flightDuration, flightDate);
      var index = trips.indexWhere((trip) => trip.id == tripId);
      if (index != -1) {
        trips[index] = GetTrip(id: tripId, name: name, description: description, flightDuration: flightDuration, flightDate: flightDate);
        trips.refresh();
      }
    } catch (e) {
      print("Error updating trip: $e");
    } finally {
      isLoading(false);
    }
  }
}