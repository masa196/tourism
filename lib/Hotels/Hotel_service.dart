import 'dart:convert';

import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/Hotels/hotel_model.dart';
import 'package:http/http.dart' as http;
class HotelService {
  var url = Uri.parse('${ServerConfiguration.domainNameServer}/api/user/searchHotel');

  Future<List<Hotels>> searchHotels(String token, String query) async {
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
        return hotelsFromJson(response.body); // استخدام الدالة المعدلة
      } catch (e) {
        print('Error parsing JSON: $e');
        return [];
      }
    } else {
      return [];
    }
  }
}
