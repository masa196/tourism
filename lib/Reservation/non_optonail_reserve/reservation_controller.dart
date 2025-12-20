
import 'package:flutter_application_1/Reservation/non_optonail_reserve/reservation_service.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ReservieController extends GetxController {
  late SecureStorage storage;
  late ReservieService service;
  String? token;
  var message;
  var reserveStatus = false;
  var responseStatus = 0;
  var bookingPrice = 0;

  @override
  void onInit() async {
    storage = SecureStorage();
    service = ReservieService();
    super.onInit();
  }

  Future<void> ReservieOnClick(int tripId) async {
    token = await storage.read('token');
    final reservationResponse = await service.reservie(token, tripId);
    token = null; // Set token value to null

    message = reservationResponse.message;
    responseStatus = reservationResponse.statusCode;
    bookingPrice = reservationResponse.bookingPrice ?? 0;
  }
}