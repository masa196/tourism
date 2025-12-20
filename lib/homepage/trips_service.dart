import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;
import 'Trips_model.dart';

class TripsService {
  var url = Uri.parse('${ServerConfiguration.domainNameServer}/api/user/getValidTrips');

  Future<List<Trips>> getTrips(String token) async {
    var response = await http.get(url, headers: {
      "Accept": "application/json",
      "Authorization": 'Bearer $token'
    });
    print(response.body);
    print(response.statusCode);
    if (response.statusCode == 200) {
      return tripsFromJson(response.body);
    } else {
      return [];
    }
  }
}
