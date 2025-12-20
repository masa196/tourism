import 'dart:convert';

import 'package:flutter_application_1/Reservation/cancle_reserve/cancle_reserve_service.dart';
import 'package:flutter_application_1/Reservation/non_optonail_reserve/reservation_service.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class cancleReservieController extends GetxController {
  late SecureStorage storage;
  late CancleReservieService service;
  String? token;
  final RxString cancelMessage = ''.obs;
  var canclereserveStatus = false;

  @override
  void onInit() async {
    storage = SecureStorage();
    service = CancleReservieService();
    super.onInit();
  }

  Future<void> CancleReservieOnClick(int reserveId) async {
    token = await storage.read('token');
    canclereserveStatus = await service.canclereservie(token, reserveId);
    if (canclereserveStatus) {
      // إعادة صياغة الرسالة لتكون جميلة عند العرض
      var jsonResponse = jsonDecode(service.message);
      cancelMessage.value = jsonResponse.entries.map((e) => '${e.key}: ${e.value}').join(', ');
    } else {
      cancelMessage.value = service.message; // استخدم الرسالة القادمة من الـ response كما هي
    }
  }
}
