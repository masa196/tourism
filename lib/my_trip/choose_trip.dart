import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_trip/choose2_trip.dart';
import 'package:flutter_application_1/my_trip/get_trip/get_trip_view.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CustomTripsPage extends StatelessWidget {
  const CustomTripsPage({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Trips',style:TextStyle(
          color: Colors.white,
            fontFamily: 'Schuyler'
        ),),
                centerTitle: true,

      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  // انتقل إلى صفحة إنشاء رحلة
                  Get.to(() => CreateTripPage());
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10.0,
                        offset: Offset(0, 50),
                      ),
                    ],
                    border: Border.all(color: Colors.blue, width: 2),
                  ),
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/splash.jpg', width: 100, height: 100, fit: BoxFit.contain),
                      SizedBox(height: 8.0),
                      Text('Create new trip',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30.0),
              GestureDetector(
                onTap: () {
                  // انتقل إلى صفحة عرض رحلي
                   Get.to(() => TripListPage());
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10.0,
                        offset: Offset(0, 50),
                      ),
                    ],
                    border: Border.all(color: Colors.blue, width: 2),
                  ),
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/travel-luggage12.png', width: 100, height: 100, fit: BoxFit.contain),
                      SizedBox(height: 8.0),
                      Text(' Show my trips ',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}