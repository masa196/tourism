import 'package:flutter_application_1/models/EssActivity.dart';
import 'package:flutter_application_1/activities/non_optional_activity/ess_activity_service.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get.dart';

class EssActivityController extends GetxController {
  late SecureStorage storage = SecureStorage();
  String? token;
  List<AllActivity> essActivityList = [];
  EssActivityService service = EssActivityService();
  var isLoading = true.obs;

  @override
  void onReady() async {
    token = await storage.read('token');
    final Map<String, dynamic>? arguments =
        Get.arguments as Map<String, dynamic>?;
    if (arguments != null) {
      print(arguments);
    } else {
      print('noo');
      // تعامل مع الحالة التي لا توجد فيها arguments
    }
    final int tripId = arguments?['id'];
    essActivityList = await service.getEssActivity(token!, tripId);
    isLoading(false);
    super.onReady();
  }
}
