import 'dart:convert';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;

class LogoutService {
  var message;

  Future<bool> logout(String? token) async {
    var response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/logout'),
      headers: {"Accept": "application/json", 'Authorization': 'Bearer $token'},
    );
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonResponse['message'];
      return true;
    } else {
      return false;
    }
  }
}
