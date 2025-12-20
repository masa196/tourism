import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/homepage/trip_model_search.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SearchService {
  var url = Uri.parse('${ServerConfiguration.domainNameServer}/api/user/search');

  Future<List<TripsS>> searchTrips(String token, String query) async {
    var body = jsonEncode({'search': query});

    var response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": 'Bearer $token',
        "Content-Type": "application/json"
      },
      body: body,
    );

    print(response.body);  // طباعة محتوى الرد للتحقق
    print(response.statusCode);  // طباعة كود الحالة للتحقق

    if (response.statusCode == 200) {
      try {
        return tripsFromJson(response.body);
      } catch (e) {
        print('Error parsing JSON: $e');
        return [];
      }
    } else {
      return [];
    }
  }
}
