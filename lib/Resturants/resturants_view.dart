import 'package:flutter/material.dart';
import 'package:flutter_application_1/Resturants/rest_card.dart';
import 'package:flutter_application_1/Resturants/rest_controller.dart';

import 'package:get/get.dart';


class RestScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final RestController controller = Get.find();

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Restaurants',style: TextStyle(
            fontFamily: 'Schuyler',color: Colors.white
        ),),
        centerTitle: true,
        backgroundColor:  Colors.blue.shade300,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for Restaurants ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: (query) {
                controller.setSearchQuery(query);
              },
            ),
          ),
          Obx(() {
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            } else if (controller.searchResults.isEmpty) {
              return Expanded(
                child: Center(
                  child: Text(
                    'No Restaurants found',
                    style: TextStyle(fontSize: 18, color: Colors.grey,fontFamily: 'Schuyler'),
                  ),
                ),
              );
            } else {
              return Expanded(
                child: ListView.builder(
                  itemCount: controller.searchResults.length,
                  itemBuilder: (BuildContext context, int index) {
                    final rest = controller.searchResults[index];
                    return RestCard(
                      rest: rest,
                    );
                  },
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}
