import 'dart:convert';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TripService {
  static const _baseUrl = '${ServerConfiguration.domainNameServer}/api/user';
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<void> createTrip(String name, String description,
      String flightDuration, String flightDate) async {
    final token = await _secureStorage.read(key: 'token');
    final response = await http.post(
      Uri.parse('$_baseUrl/StoreTrips'),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Authorization': 'Bearer $token',
      },
      body: {
        'name': name,
        'description': description,
        'flight_duration': flightDuration,
        'flight_date': flightDate,
      },
    );

    if (response.statusCode != 200) {
      print('Failed to create trip. Status code: ${response.statusCode}');
      print('Response body: ${response.body}');
      throw Exception('Failed to create trip');
    }
  }
}
