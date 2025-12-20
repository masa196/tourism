import 'package:flutter_application_1/activities/non_optional_activity/ess_activity_service.dart';
import 'package:flutter_application_1/activities/optional_activity/non_ess_activity_service.dart';
import 'package:flutter_application_1/activity_details/activity_Details_service.dart';
import 'package:flutter_application_1/activity_details/activity_details_model.dart';
import 'package:flutter_application_1/models/EssActivity.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapPage extends StatelessWidget {
  final int tripId;
  MapPage({required this.tripId});

  final EssActivityService essActivityService = EssActivityService();
  final NonEssActivityService nonEssActivityService = NonEssActivityService();
  final ActivityDetailsService activityDetailsService = ActivityDetailsService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FutureBuilder<List<Marker>>(
            future: _getActivityMarkers(tripId),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text('No activities found'));
              } else {
                return FlutterMap(
                  options: MapOptions(
                    initialCenter: snapshot.data!.isNotEmpty
                        ? snapshot.data![0].point
                        : LatLng(0, 0),
                    initialZoom: 10.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                      subdomains: ['a', 'b', 'c'],
                      backgroundColor: Color.fromARGB(255, 255, 255, 255),
                    ),
                    MarkerLayer(
                      markers: snapshot.data!,
                    ),
                  ],
                );
              }
            },
          ),
          Positioned(
            top: 24,
            left: 10,
            width: 9,
            child: FloatingActionButton(
              backgroundColor: Colors.transparent,
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Icon(Icons.arrow_back_ios, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Future<List<Marker>> _getActivityMarkers(int tripId) async {
    List<Marker> markers = [];
    try {
      String? token = await SecureStorage().read('token');


      List<AllActivity> essActivities = await essActivityService.getEssActivity(token!, tripId);
      markers.addAll(await _createMarkersFromActivities(essActivities, token));


      List<AllActivity> nonEssActivities = await nonEssActivityService.getNonEssActivity(token, tripId);
      markers.addAll(await _createMarkersFromActivities(nonEssActivities, token));

    } catch (e) {
      print('Error fetching activity markers: $e');
    }
    return markers;
  }

  Future<List<Marker>> _createMarkersFromActivities(List<AllActivity> activities, String token) async {
    List<Marker> markers = [];
    for (var activity in activities) {
      ActivityDetailsModel? details = await activityDetailsService.getActivityDetails(token, activity.id);
      if (details != null) {
        markers.add(
          Marker(
            width: 80.0,
            height: 80.0,
            point: LatLng(double.parse(details.latitude), double.parse(details.longitude)),
            child: Column(
              children: [
                Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 30.0,
                ),
                Container(
                  color: Colors.transparent,
                  child: Text(
                    activity.name,
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    }
    return markers;
  }
}
