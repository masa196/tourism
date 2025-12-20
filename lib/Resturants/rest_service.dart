import 'dart:convert';

import 'package:flutter_application_1/Resturants/rest_model.dart';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;

class RestService {
  var url = Uri.parse('${ServerConfiguration.domainNameServer}/api/user/searchRest');

  Future<List<Rest>> searchRest(String token, String query) async {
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
        return RestFromJson(response.body);
      } catch (e) {
        print('Error parsing JSON: $e');
        return [];
      }
    } else {
      return [];
    }
  }
}


