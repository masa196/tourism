import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_model.dart';
import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_res_service.dart';
import 'package:flutter_application_1/models/EssActivity.dart';
import 'package:flutter_application_1/activities/non_optional_activity/ess_activity_service.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get.dart';
class AllReserveController extends GetxController {
  late SecureStorage storage = SecureStorage();
  String? token;
  List<AllRserves> resList = [];
  GetReserveService service = GetReserveService();
  var isLoading = false.obs;

  @override
  void onReady() async {
    token = await storage.read('token');
    final Map<String, dynamic>? arguments =
        Get.arguments as Map<String, dynamic>?;
    if (arguments != null) {
      print(arguments);
    } else {
      print('noo');
      // Handle the case where there are no arguments
    }
    isLoading(true);
    resList = await service.getallres(token!);
    isLoading(false);
    super.onReady();
    update(); 
  }

  void removeReservation(int index) {
    resList.removeAt(index);
    update(); // Update the UI
  }
}
