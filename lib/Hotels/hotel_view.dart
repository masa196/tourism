import 'package:flutter/material.dart';
import 'package:flutter_application_1/Hotels/hotel_controller.dart';
import 'package:get/get.dart';
import 'hotel_card.dart';

class HotelScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final HotelController controller = Get.find();

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Hotels',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Schuyler',
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade300,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for hotels by name, location, or rating...',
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
              return const Center(child: CircularProgressIndicator());
            } else if (controller.searchResults.isEmpty) {
              return const Expanded(
                child: Center(
                  child: Text(
                    'No hotels found',
                    style: TextStyle(
                        fontSize: 18, color: Colors.grey, fontFamily: 'Schuyler'),
                  ),
                ),
              );
            } else {
              return Expanded(
                child: ListView.builder(
                  itemCount: controller.searchResults.length,
                  itemBuilder: (BuildContext context, int index) {
                    final hotel = controller.searchResults[index];
                    return HotelCard(
                      hotel: hotel,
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