import 'package:flutter/material.dart';
import 'package:flutter_application_1/Reservation/optional_activ_reserve/optional_reserve_controller.dart';
import 'package:flutter_application_1/activity_card/activity_card_view.dart';
import 'package:get/get.dart';
import '../../constant.dart';
import 'non_ess_activity_controller.dart';

class NonEssActivities extends StatelessWidget {
  optionalReservieController controller3 =
      Get.put(optionalReservieController());
    //final int tripId = arguments?['id'];
    final int TripId = Get.arguments?['id'];
    List<int> selectedActivities = []; // تعريف المتغير هنا

 void printActivityId(int activityId) {
    print('Selected Activity ID: $activityId');
     selectedActivities.add(activityId); 
  }
  @override
  Widget build(BuildContext context) {
    final NonEssActivityController controller = Get.find();
     //List<int> selectedActivities = [];
    return SafeArea(
      child: Container(
        decoration: gradientBackground,
        child: Scaffold(
          appBar: AppBar(
            iconTheme: IconThemeData(color: Colors.blue),
            title: Text(
              " Additional activites : ",
              style: TextStyle(color: Colors.blue),
            ),
            backgroundColor: Colors.white,
          ),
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
                            "after you choose the acitivity will be added to your trip and you will pay for them are you sure ?"),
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
        onClickadditonalreservie(context, TripId);

  },
  child: Text(" reserve now "),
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
                    " Select what you want then chick here to reserve   : ",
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
                    itemCount: controller.nonEssActivityList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return ActitityCardView2(
                        nonEssActivity: controller.nonEssActivityList[index],
                         onTap: () {
                  Get.toNamed('/activityDetails', arguments: {
                    'id': controller.nonEssActivityList[index].id
                  });
                },
                onLongPressCallback: () {
                  printActivityId(controller.nonEssActivityList[index].id);
                },
              
                        
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void onClickadditonalreservie(BuildContext context, int tripId) async {
    // Pass the selected activities to the service
    await controller3.optionalReservieOnClick(tripId, selectedActivities);



    if (controller3.responseStatus == 200) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Booking Successful"),
            content: Text(
              "The flight and activity has been booked successfully.\nBooking price: ${controller3.bookingPrice}",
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
    } else if (controller3.responseStatus == 402) {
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
    } else if (controller3.responseStatus == 401) {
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
