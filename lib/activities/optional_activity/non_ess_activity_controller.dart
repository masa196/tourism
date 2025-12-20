import 'package:flutter_application_1/models/EssActivity.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get.dart';

import 'non_ess_activity_service.dart';

class NonEssActivityController extends GetxController {
  late SecureStorage storage = SecureStorage();
  String? token;
  List<AllActivity> nonEssActivityList = [];
  NonEssActivityService service = NonEssActivityService();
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
    }
    final int tripId = arguments?['id'];
    nonEssActivityList = await service.getNonEssActivity(token!, tripId);
    isLoading(false);
    super.onReady();
  }
}
