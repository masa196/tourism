import 'dart:convert';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ActivityService {
  static const _baseUrl = '${ServerConfiguration.domainNameServer}/api/user';
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<void> createActivities(
      int tripId, List<Map<String, String>> activities) async {
    final token = await _secureStorage.read(key: 'token');
    final Map<String, String> body = {
      'user_trip_id': tripId.toString(),
    };

    for (int i = 0; i < activities.length; i++) {
      body['activities[$i][name]'] = activities[i]['name']!;
      body['activities[$i][description]'] = activities[i]['description']!;
      body['activities[$i][act_duration]'] = activities[i]['act_duration']!;
    }

    final response = await http.post(
      Uri.parse('$_baseUrl/StoreAct'),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Authorization': 'Bearer $token',
      },
      body: body,
    );

    if (response.statusCode != 200) {
      print('Failed to create activities. Status code: ${response.statusCode}');
      print('Response body: ${response.body}');
      throw Exception('Failed to create activities');
    }
  }
}
