import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_trip/store_activity/store_act_service.dart';

class ActivityController {
  final ActivityService _activityService = ActivityService();

  Future<void> createActivities(BuildContext context, int tripId, List<Map<String, String>> activities) async {
    try {
      await _activityService.createActivities(tripId, activities);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Activities added successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add activities: $e')),
      );
    }
  }
}
