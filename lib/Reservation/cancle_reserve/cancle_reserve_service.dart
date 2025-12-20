import 'dart:convert';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;

class CancleReservieService {
  var message;

  Future<bool> canclereservie(String? token, int reserve_id) async {
    var response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/cancelBooking/$reserve_id'),
      headers: {"Accept": "application/json", 'Authorization': 'Bearer $token'},
    );
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonEncode(jsonResponse);  // حفظ الاستجابة كـ JSON String
      return true;
    } else if (response.statusCode == 400) {
      // Handle 400 Bad Request scenario
      message = 'The reservation cannot be canceled at least one week before the start date of the trip';
      return false;
    } else {
      // Handle other error scenarios
      message = 'An error occurred. Please try again later.';
      return false;
    }
  }
}
