import 'dart:convert';
import 'package:flutter_application_1/favourites/get_all_fav/get_all_fav_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../config/config_server.dart';

class ApiService {
  final String baseUrl = '${ServerConfiguration.domainNameServer}/api/user/getFav';
  final storage = FlutterSecureStorage();

  Future<String?> getToken() async {
    return await storage.read(key: 'token');
  }

Future<List<FavoriteItem>?> getFavorites() async {
  final token = await getToken();
  final response = await http.get(
    Uri.parse(baseUrl),
    headers: {
      'Authorization': 'Bearer $token',
    },
  );

  if (response.statusCode == 200) {
    List jsonResponse = json.decode(response.body);
    return jsonResponse.map((item) => FavoriteItem.fromJson(item)).toList();
  } else {
    // بدلاً من الرمي بالاستثناء، يمكنك إرجاع قيمة فارغة
    return [];
  }
}
}
