import 'package:flutter/material.dart';
import 'package:flutter_application_1/Reservation/non_optonail_reserve/reservation_controller.dart';

import 'package:flutter_application_1/activity_card/activity_card_view.dart';
import 'package:flutter_application_1/activity_details/activity_details_view.dart';
import 'package:flutter_application_1/constant.dart';

import 'package:flutter_application_1/routes+bottom_bar/routes.dart';

import 'package:get/get.dart';

import 'ess_activity_controller.dart';

class Activities extends StatelessWidget {
  ReservieController controller2 = Get.put(ReservieController());
  @override
  Widget build(BuildContext context) {
    final EssActivityController controller = Get.find();

    final int TripId = Get.arguments?['id'];
    return SafeArea(
      child: Container(
        decoration: gradientBackground,
        child: Scaffold(
          appBar: AppBar(
              iconTheme: IconThemeData(color: Colors.blue),
              title: Text(
                " Essential activites  : ",
                style: TextStyle(color: Colors.blue),
              ),
              backgroundColor: Colors.white),
          backgroundColor: Colors.transparent,
          body: Column(
            children: [
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("confirm reservation  "),
                        content: Text(
                            "if you click in reserve now  you will experience only essential activtes ) or you can add another activites for this trip then reserve... "),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context)
                                  .pop(); // To close the dialog
                            },
                            child: Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () {
                              // Perform log out action here
                              onClickreservie(context, TripId);
                            },
                            child: Text(" reserve now "),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              Get.toNamed(AppPage.oActivity,
                                  arguments: {'id': TripId});
                            },
                            child: Text(" add another activity : "),
                          ),
                        ],
                        actionsAlignment: MainAxisAlignment.spaceAround,
                      );
                    },
                  );
                },
                child: Container(


                  height: MediaQuery.sizeOf(context).height * 0.15,
                  width: MediaQuery.sizeOf(context).width,
                  margin: EdgeInsets.only(left: 25, bottom: 15,right:25,top: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                    border: Border.all(color: Colors.lightBlue, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      "Click here to reserve / see additional activities",
                      style: TextStyle(color: Colors.blue, fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

              ),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.isTrue) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    itemCount: controller.essActivityList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return ActivityCardView1(
                        essActivity: controller.essActivityList[index],
                        onTap: () {
                          Get.toNamed('/activityDetails', arguments: {
                            'id': controller.essActivityList[index].id,
                            'name': controller.essActivityList[index].name,
                          });
                        },
                      );
                    },
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }

  void onClickreservie(BuildContext context, int tripId) async {
    await controller2.ReservieOnClick(tripId);

    if (controller2.responseStatus == 200) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Booking Successful"),
            content: Text(
              "The flight has been booked successfully.\nBooking price: ${controller2.bookingPrice}",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    } else if (controller2.responseStatus == 402) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Sorry"),
            content: Text("Sorry, you cannot book the same flight again."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    } else if (controller2.responseStatus == 401) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Insufficient Wallet Balance"),
            content: Text(
                "Sorry, there is not enough wallet balance to book this trip."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Error"),
            content: Text("An error occurred while booking the flight."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    }
  }
}

_bottombarItem(IconData? icon, String label) {
  return BottomNavigationBarItem(
    icon: icon != null
        ? Icon(icon)
        : SizedBox
        .shrink(), // استخدم SizedBox.shrink() عندما تكون الأيقونة null لتجنب الخطأ
    label: label,
  );
}
