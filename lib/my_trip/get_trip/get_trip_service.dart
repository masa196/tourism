// services/trip_service.dart
import 'dart:convert';
import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_model.dart';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/my_trip/get_trip/get_trip_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class GetTripService {
  final String baseUrl = '${ServerConfiguration.domainNameServer}/api/user';
  final storage = const FlutterSecureStorage();

  Future<List<GetTrip>> fetchTrips() async {
    String? token = await storage.read(key: 'token');
    final response = await http.get(
      Uri.parse('$baseUrl/indexTrips'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> outerList = jsonDecode(response.body);
      List<dynamic> tripsJson = outerList[0];
      return tripsJson
          .map((trip) => GetTrip.fromJson(trip as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load trips');
    }
  }

  Future<void> deleteTrip(int tripId) async {
    String? token = await storage.read(key: 'token');
    final response = await http.post(
      Uri.parse('$baseUrl/DestroyTrips/$tripId'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete trip');
    }
  }

  Future<void> updateTrip(int tripId, String name, String description,
      int flightDuration, String flightDate) async {
    String? token = await storage.read(key: 'token');
    final response = await http.post(
      Uri.parse('$baseUrl/UpdateTrips/$tripId'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'description': description,
        'flight_duration': flightDuration,
        'flight_date': flightDate,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update trip');
    }
  }
}
