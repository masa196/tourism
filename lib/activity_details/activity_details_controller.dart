import 'package:flutter_application_1/activity_details/activity_Details_service.dart';
import 'package:flutter_application_1/activity_details/activity_details_model.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:get/get.dart';

class ActivityDetailsController extends GetxController {
  late SecureStorage storage = SecureStorage();
  String? token;
  ActivityDetailsModel? activityDetails;
  ActivityDetailsService service = ActivityDetailsService();
  var isLoading = true.obs;

  @override
  void onReady() async {
    token = await storage.read('token');
    final Map<String, dynamic>? arguments =
        Get.arguments as Map<String, dynamic>?;
    if (arguments != null) {
      print(arguments);
    } else {
      print('no arguments');
    }
    final int tripId = arguments?['id'];
    activityDetails = await service.getActivityDetails(token!, tripId);
    isLoading(false);
    super.onReady();
  }
}
