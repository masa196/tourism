import 'dart:convert';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;

class ReservationResponse {
  final int statusCode;
  final String message;
  final int? bookingPrice;

  ReservationResponse({
    required this.statusCode,
    required this.message,
    this.bookingPrice,
  });
}

class ReservieService {
  Future<ReservationResponse> reservie(String? token, int id) async {
    var response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/bookingTrip/$id'),
      headers: {"Accept": "application/json", 'Authorization': 'Bearer $token'},
    );
    print(response.body);
    print(response.statusCode);

    final jsonResponse = jsonDecode(response.body);
    final message = jsonResponse['message'];
    final bookingPrice = jsonResponse['Booking price'] as int?;

    return ReservationResponse(
      statusCode: response.statusCode,
      message: message,
      bookingPrice: bookingPrice,
    );
  }
}
