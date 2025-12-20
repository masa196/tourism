import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_model.dart';
import 'package:flutter_application_1/models/EssActivity.dart';
import 'package:http/http.dart ' as http;

import '../../../config/config_server.dart';

class GetReserveService {
  // Uri geturl(int id) {
  //   return Uri.parse(ServerConfiguration.domainNameServer +
  //       ServerConfiguration.getEssActivity(id));
  // }

  Future<List<AllRserves>> getallres(String token) async {
    var response = await http.get( Uri.parse('${ServerConfiguration.domainNameServer}/api/user/getAllMyBookings'), headers: {
      "Accept": "application/json",
      "Authorization": 'Bearer $token'
    });
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      return allreservesFromJson(response.body);
    } else {
      print("false");
      return [];
    }
  }
}
