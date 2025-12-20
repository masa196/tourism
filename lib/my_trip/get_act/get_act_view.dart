import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_trip/get_act/get_act_controller.dart';
import 'package:flutter_application_1/my_trip/get_act/get_act_model.dart';
import 'package:get/get.dart';

class ActivityListPage extends StatelessWidget {
  final int tripId;

  ActivityListPage({super.key, required this.tripId});

  final ActivityTripController activityController =
      Get.put(ActivityTripController());

  @override
  Widget build(BuildContext context) {
    activityController.fetchActivities(tripId);

    return Scaffold(
      appBar: AppBar(
        title:  Text('My  AC tivities',style:TextStyle(
          color: Colors.white,
            fontFamily: 'Schuyler'
        ),),
        centerTitle: true,
      ),
      body: Obx(() {
        if (activityController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (activityController.activities.isEmpty) {
          return const Center(child: Text('No activities found.'));
        }

        return ListView.builder(
          itemCount: activityController.activities.length,
          itemBuilder: (context, index) {
            final activity = activityController.activities[index];
            return Card(
              margin: const EdgeInsets.all(12.0),
              elevation: 50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
                side: const BorderSide(
                    color: Colors.blue, width: 4.0), // إضافة الإطار الأزرق هنا
              ),
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/images/honeymoon.png', // المسار للصورة التي أشرت إليها
                        width: 100,
                        height: 100,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              Text(
                                'Name: ${activity.name}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                                softWrap: true,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Duration: ${activity.actDuration} days',
                                style: const TextStyle(fontSize: 15),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Description: ${activity.description}',
                                style: const TextStyle(fontSize: 15),
                                softWrap: true,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 50.0, bottom: 70),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  _showEditDialog(context, activity);
                                },
                              ),
                              const SizedBox(height: 8),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  _showDeleteDialog(context, activity.id);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  void _showDeleteDialog(BuildContext context, int activityId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Activity'),
          content: const Text('Are you sure you want to delete this activity?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                activityController.deleteActivity(activityId);
                Navigator.of(context).pop();
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void _showEditDialog(BuildContext context, ActivityTrip activity,
      {String? field}) {
    TextEditingController nameController =
        TextEditingController(text: activity.name);
    TextEditingController descriptionController =
        TextEditingController(text: activity.description);
    TextEditingController durationController =
        TextEditingController(text: activity.actDuration);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Activity'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (field == null || field == 'name')
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                if (field == null || field == 'description')
                  TextField(
                    controller: descriptionController,
                    decoration: const InputDecoration(labelText: 'Description'),
                  ),
                if (field == null || field == 'act_duration')
                  TextField(
                    controller: durationController,
                    decoration: const InputDecoration(labelText: 'Duration'),
                  ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                String updatedName = nameController.text;
                String updatedDescription = descriptionController.text;
                String updatedDuration = durationController.text;

                activityController.updateActivity(activity.id, updatedName,
                    updatedDescription, updatedDuration);
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
