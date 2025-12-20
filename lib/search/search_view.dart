import 'package:flutter/material.dart';
import 'package:flutter_application_1/constant.dart';
import 'package:flutter_application_1/search/search_controller.dart';
import 'package:flutter_application_1/search/search_trip_card_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


class SearchView extends StatelessWidget {
  const SearchView({Key? key});

  @override
  Widget build(BuildContext context) {
    final SearchController1 controller = Get.put(SearchController1());

    return SafeArea(
      child: Container(
        decoration: gradientBackground,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            iconTheme: IconThemeData(color: Colors.blue),
            backgroundColor: Colors.white,
            title: Text(
              'Search For Trips',
              style: TextStyle(
                fontFamily: 'Schuyler',
                color: Colors.blue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (value) => controller.setSearchQuery(value),
                        decoration: InputDecoration(
                          labelText: 'Search by trip name or location or price',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: Icon(Icons.search, color: Colors.blue),
                        ),
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.isTrue && controller.searchResults.isEmpty) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (controller.searchResults.isEmpty) {
                    return Center(
                      child: Text(
                        "No trips found",
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: controller.searchResults.length,
                    itemBuilder: (BuildContext context, int index) {
                      final trip = controller.searchResults[index];
                      return SearchTripCardView(
                        trips: trip,
                        onPressed: () {
                          Get.toNamed('/activity', arguments: {'id': trip.id});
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
}
