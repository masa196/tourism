import 'package:flutter/material.dart';
import 'package:flutter_application_1/Reservation/cancle_reserve/cancle_reserve_controller.dart';
import 'package:flutter_application_1/Reservation/cancle_reserve/cancle_reserve_service.dart';
import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_controller.dart';
import 'package:flutter_application_1/Reservation/non_optonail_reserve/reservation_controller.dart';
import 'package:flutter_application_1/activities/non_optional_activity/ess_activity_controller.dart';

import 'package:flutter_application_1/activity_card/activity_card_view.dart';
import 'package:flutter_application_1/activity_details/activity_details_view.dart';
import 'package:flutter_application_1/constant.dart';

import 'package:flutter_application_1/routes+bottom_bar/routes.dart';
import 'package:get/get.dart';

class Reservation extends StatefulWidget {
  final AllReserveController controller2 = Get.find();
  final cancleReservieController controller3 =
  Get.put(cancleReservieController());

  Reservation({super.key});

  @override
  _ReservationState createState() => _ReservationState();
}

class _ReservationState extends State<Reservation> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: gradientBackground,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            title: const Text(
              'My Reservation ',
              style: TextStyle(color: Colors.blue,
                fontFamily: 'Schuyler',),
            ),
            backgroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.white),
          ),

          body: Column(

            children: [
              Expanded(
                child: Obx(() {
                  if (widget.controller2.isLoading.isTrue) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (widget.controller2.resList.isEmpty) {
                    return const Center(
                      child: Text(
                        'No reservations',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(155, 73, 67, 67),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: ListView.builder(
                      itemCount: widget.controller2.resList.length,
                      itemBuilder: (BuildContext context, int index) {
                        final reservation = widget.controller2.resList[index];
                        return SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                bottom: 16, left: 16, right: 16),
                            child: ListTile(
                              onTap: () {
                                // Implement navigation to reservation details if needed
                              },
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 5),
                              leading: const Icon(Icons.calendar_today,
                                  color: Colors.blue),
                              title: Text(
                                'Reservation Number: ${reservation.id}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(
                                    'Flight Name: ${reservation.trip.flight_name}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                        fontSize: 11
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Location: ${reservation.trip.location}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Payment Status: ${reservation.payment_status}',
                                    style: TextStyle(
                                      color: reservation.payment_status == 'Paid'
                                          ? Colors.green
                                          : Colors.red,
                                        fontSize: 11
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Reservation Status: ${reservation.reservation_status}',
                                    style: TextStyle(
                                      color: reservation.reservation_status ==
                                          'Confirmed'
                                          ? Colors.green
                                          : Colors.red,
                                        fontSize: 11
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Booking Price: ${reservation.booking_price} SAR',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                        fontSize: 11
                                    ),
                                  ),
                                ],
                              ),
                              tileColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                    color: Colors.blue, width: 2),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              trailing: ElevatedButton(
                                onPressed: () {
                                  int tripId = reservation.id;
                                  onClickcanclereservie(context, tripId, index);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onClickcanclereservie(
      BuildContext context, int tripId, int index) async {
    await widget.controller3.CancleReservieOnClick(tripId);
    if (widget.controller3.canclereserveStatus) {
      setState(() {
        widget.controller2
            .removeReservation(index); // Remove reservation from the list
      });
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Cancellation Message'),
            content: Obx(() => Text(widget.controller3.cancelMessage.value)),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Okay'),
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
            title: const Text('Error'),
            content: Obx(() => Text(widget.controller3.cancelMessage.value)),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Okay'),
              ),
            ],
          );
        },
      );
    }
  }
}
