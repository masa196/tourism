import 'package:get/get.dart';
import '../routes+bottom_bar/routes.dart';
import '../splash/native_service/secure_storage.dart';
import '../notification_service.dart';

class SplashController extends GetxController {
  late SecureStorage storage;

  @override
  void onInit() {
    super.onInit();
    print("SplashController initialized");
    storage = SecureStorage();
    checkToken();
  }

  Future<void> checkToken() async {
    String? token = await storage.read('token');
    Future.delayed(
      const Duration(seconds: 5),
          () async {
        if (token != null) {
          print(token);
          // تأكد من تمرير BuildContext هنا:
          await NotificationService.initialize(Get.context!);
          Get.offAllNamed(AppPage.bottom_bar);
        } else {
          Get.offAllNamed('/logIn');
          print('there is no token');
        }
      },
    );
  }
}
