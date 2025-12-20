import 'package:flutter/material.dart';
import 'package:flutter_application_1/constant.dart';

class Reservation_view extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
          decoration: gradientBackground,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Stack(
              children: [
                Center(
                  child: Text(
                    "your reservation will be here .... ",
                    style: TextStyle(fontStyle: FontStyle.italic, fontSize: 20),
                  ),
                ),

                // Add other widgets on top of the image if needed
              ],
            ),
          )),
    );
  }
}
