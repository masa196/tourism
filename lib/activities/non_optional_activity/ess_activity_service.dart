import 'package:flutter_application_1/models/EssActivity.dart';
import 'package:http/http.dart ' as http;

import '../../config/config_server.dart';

class EssActivityService {
  Uri geturl(int id) {
    return Uri.parse(ServerConfiguration.domainNameServer +
        ServerConfiguration.getEssActivity(id));
  }

  Future<List<AllActivity>> getEssActivity(String token, int id) async {
    var response = await http.get(geturl(id), headers: {
      "Accept": "application/json",
      "Authorization": 'Bearer $token'
    });
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      return allActivityFromJson(response.body);
    } else {
      print("false");
      return [];
    }
  }
}
