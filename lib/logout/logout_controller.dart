import 'package:flutter_application_1/logout/logout_service.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get.dart';

class LogoutController extends GetxController {
  late SecureStorage storage;
  late LogoutService service;
  String? token;
  var message;
  var logoutStatus = false;

  @override
  void onInit() async {
    storage = SecureStorage();
    service = LogoutService();
    super.onInit();
  }

  Future<void> logoutOnClick() async {
    token = await storage.read('token');
    await storage.delete();
    logoutStatus = await service.logout(token);
    message = service.message;
    token = null; // Set token value to null
  }
}
