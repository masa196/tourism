import 'dart:convert';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class FavoriteremoveService {
  final String baseUrl = '${ServerConfiguration.domainNameServer}/api/user/removeFav';
  final storage = FlutterSecureStorage();

  Future<bool> removeFavorites(String type, int id) async {
    String? token = await storage.read(key: 'token');

    if (token == null) {
      print('Token is null');
      return false;
    }

    var response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        'Authorization': 'Bearer $token'
      },
      body: {
        'type': type,
        'id': id.toString(),
      },
    );

    if (response.statusCode == 200) {
      print(response.body);
      return true;
    } else {
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');
      return false;
    }
  }
}
