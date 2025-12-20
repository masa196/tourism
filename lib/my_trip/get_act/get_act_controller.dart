import 'package:flutter_application_1/my_trip/get_act/get_act_model.dart';
import 'package:flutter_application_1/my_trip/get_act/get_act_service.dart';
import 'package:flutter_application_1/my_trip/store_activity/store_act_service.dart';
import 'package:get/get.dart';

class ActivityTripController extends GetxController {
  final ActivityTripService _activityService = ActivityTripService();
  var activities = <ActivityTrip>[].obs;
  var isLoading = false.obs;

  void fetchActivities(int tripId) async {
    isLoading(true);
    try {
      var fetchedActivities = await _activityService.fetchActivities(tripId);
      activities.assignAll(fetchedActivities);
    } catch (e) {
      print("Error fetching activities: $e");
    } finally {
      isLoading(false);
    }
  }

  void deleteActivity(int activityId) async {
    isLoading(true);
    try {
      await _activityService.deleteActivity(activityId);
      activities.removeWhere((activity) => activity.id == activityId);
    } catch (e) {
      print("Error deleting activity: $e");
    } finally {
      isLoading(false);
    }
  }

  void updateActivity(int activityId, String name, String description, String actDuration) async {
    isLoading(true);
    try {
      await _activityService.updateActivity(activityId, name, description, actDuration);
      var index = activities.indexWhere((activity) => activity.id == activityId);
      if (index != -1) {
        activities[index] = ActivityTrip(id: activityId, name: name, description: description, actDuration: actDuration);
        activities.refresh();
      }
    } catch (e) {
      print("Error updating activity: $e");
    } finally {
      isLoading(false);
    }
  }
}