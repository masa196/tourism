import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_trip/store_trip/store_trip_service.dart';


class TripController {
  final TripService _tripService = TripService();

  Future<void> createTrip(BuildContext context, String name, String description, String flightDuration, String flightDate) async {
    try {
      await _tripService.createTrip(name, description, flightDuration, flightDate);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Trip created successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to create trip: $e')),
      );
    }
  }
}