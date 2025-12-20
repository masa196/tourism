import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/my_trip/get_act/get_act_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ActivityTripService {
  final String baseUrl = '${ServerConfiguration.domainNameServer}/api/user';
  final storage = const FlutterSecureStorage();

  Future<List<ActivityTrip>> fetchActivities(int tripId) async {
    String? token = await storage.read(key: 'token');
    final response = await http.get(
      Uri.parse('$baseUrl/ShowAct/$tripId'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> activitiesJson = jsonDecode(response.body)[0]['activities'];
      return activitiesJson
          .map((activity) =>
              ActivityTrip.fromJson(activity as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load activities');
    }
  }

  Future<void> deleteActivity(int activityId) async {
    String? token = await storage.read(key: 'token');
    final response = await http.post(
      Uri.parse('$baseUrl/DestroyAct/$activityId'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete activity');
    }
  }

  Future<void> updateActivity(int activityId, String name, String description,
      String actDuration) async {
    String? token = await storage.read(key: 'token');
    final response = await http.post(
      Uri.parse('$baseUrl/UpdateAct/$activityId'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'description': description,
        'act_duration': actDuration,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update activity');
    }
  }
}
