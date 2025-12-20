
import 'package:flutter_application_1/Reservation/non_optonail_reserve/reservation_service.dart';
import 'package:flutter_application_1/Reservation/optional_activ_reserve/optional_reserve_service.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class optionalReservieController extends GetxController {
  late SecureStorage storage;
  late optionalReservieService optionalReservie;
  String? token;
  var message;
  var reserveStatus = false;
  var responseStatus = 0;
  var bookingPrice = 0;
  double totalPrice = 0.0; // إضافة خاصية إجمالي السعر

  
  @override
  void onInit() async {
    storage = SecureStorage();
    optionalReservie = optionalReservieService();
    super.onInit();
  }
 Future<void> optionalReservieOnClick(int tripId,List<int> selectedActivities) async {
    token = await storage.read('token');
 final reservationResponse = await optionalReservie.optionalreservie(token, tripId, selectedActivities); 
    token = null; // Set token value to null

    message = reservationResponse.message;
    responseStatus = reservationResponse.statusCode;
    bookingPrice = reservationResponse.bookingPrice ?? 0;
    
  }
  
}