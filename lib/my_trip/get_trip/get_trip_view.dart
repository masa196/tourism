import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_trip/get_act/get_act_view.dart';
import 'package:flutter_application_1/my_trip/get_trip/get_trip_controller.dart';
import 'package:flutter_application_1/my_trip/get_trip/get_trip_model.dart';
import 'package:flutter_application_1/my_trip/store_trip/store_trip_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class TripListPage extends StatelessWidget {
  final GetTripController tripController = Get.put(GetTripController());

  TripListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Trips',style:TextStyle(
          color: Colors.white,
            fontFamily: 'Schuyler'
        ),),
        centerTitle: true,
      ),
      body: Obx(() {
        if (tripController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (tripController.trips.isEmpty) {
          return const Center(child: Text('No trips found.'));
        }

        return ListView.builder(
          itemCount: tripController.trips.length,
          itemBuilder: (context, index) {
            final trip = tripController.trips[index];
            return Card(
                margin: const EdgeInsets.all(12.0),
                elevation: 50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  side: const BorderSide(
                      color: Colors.blue,
                      width: 4.0), // إضافة الإطار الأزرق هنا
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(children: [
                    Center(
                      child: Image.asset(
                        'assets/images/travel.png',
                        width: 80,
                        height: 80,
                      ),
                    ),
                    const SizedBox(height: 13),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Trip ID: ${trip.id}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Name: ${trip.name}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                  softWrap: true,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Duration: ${trip.flightDuration} days',
                                  style: const TextStyle(fontSize: 13),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Date: ${trip.flightDate}',
                                  style: const TextStyle(fontSize: 13),
                                  softWrap: true,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Description: ${trip.description}',
                                  style: const TextStyle(fontSize: 13),

                                ),
                                const SizedBox(height: 8),
                              ]),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 50.0, bottom: 40),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_forward,
                                    color: Colors.blue),
                                onPressed: () {
                                  Get.to(
                                      () => ActivityListPage(tripId: trip.id));
                                },
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  _showEditDialog(context, trip);
                                },
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  _showDeleteDialog(context, trip.id);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ]),
                ));
          },
        );
      }),
    );
  }

  void _showDeleteDialog(BuildContext context, int tripId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Trip'),
          content: const Text('Are you sure you want to delete this trip?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                tripController.deleteTrip(tripId);
                Navigator.of(context).pop();
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void _showEditDialog(BuildContext context, GetTrip trip) {
    TextEditingController nameController =
        TextEditingController(text: trip.name);
    TextEditingController descriptionController =
        TextEditingController(text: trip.description);
    TextEditingController durationController =
        TextEditingController(text: trip.flightDuration.toString());
    TextEditingController dateController =
        TextEditingController(text: trip.flightDate);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Trip'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                TextField(
                  controller: durationController,
                  decoration: const InputDecoration(labelText: 'Duration'),
                ),
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(labelText: 'Date'),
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
                int updatedDuration = int.parse(durationController.text);
                String updatedDate = dateController.text;

                tripController.updateTrip(trip.id, updatedName,
                    updatedDescription, updatedDuration, updatedDate);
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
