import 'package:http/http.dart ' as http;
import 'activity_details_model.dart';
import '../../config/config_server.dart';

class ActivityDetailsService {
  Uri geturl(int id) {
    return Uri.parse(ServerConfiguration.domainNameServer +
        ServerConfiguration.getActivityDetails(id));
  }

  Future<ActivityDetailsModel?> getActivityDetails(String token, int id) async {
    var response = await http.get(geturl(id), headers: {
      "Accept": "application/json",
      "Authorization": 'Bearer $token'
    });
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      return activityDetailsFromJson(response.body);
    } else {
      print("Failed to load activity details");
      return null;
    }
  }
}
