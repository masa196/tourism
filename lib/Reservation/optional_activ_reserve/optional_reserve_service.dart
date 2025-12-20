import 'dart:convert';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;

class optionalReservationResponse {
  final int statusCode;
  final String message;
  final int? bookingPrice;

  optionalReservationResponse({
    required this.statusCode,
    required this.message,
    this.bookingPrice,
  });
}

class optionalReservieService {
 Future<optionalReservationResponse> optionalreservie(String? token, int tripid,List<int> optionalActivities) async {
  
 var body = {};

    for (int i = 0; i < optionalActivities.length; i++) {
      body['optional_activities[$i][id]'] = optionalActivities[i].toString();
    }
    var response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/bookingTrip/$tripid'),
      headers: {"Accept": "application/json", 'Authorization': 'Bearer $token'},
             body: body,

    );
    print(response.body);
    print(response.statusCode);

    final jsonResponse = jsonDecode(response.body);
    final message = jsonResponse['message'];
    final bookingPrice = jsonResponse['Booking price'] as int?;

    return optionalReservationResponse(
      statusCode: response.statusCode,
      message: message,
      bookingPrice: bookingPrice,
    );
  }
}
