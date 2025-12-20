import 'package:favorite_button/favorite_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Resturants/rest_model.dart';
import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';
import 'package:flutter_application_1/favourites/remove_from_fav/remove_from_fav_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../config/config_server.dart';

class RestCard extends StatefulWidget {
  final Rest rest;

  const RestCard({super.key, required this.rest});

  @override
  _RestCardState createState() => _RestCardState();
}

class _RestCardState extends State<RestCard>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  bool isLoading = false;
  final FavoriteRestController favoriterestController = Get.find();
  final RemoveFavoriteController removeFavoriteController = Get.find();
  void _toggleExpanded() {
    setState(() {
      isLoading = true;
    });

    // Simulate a shorter delay to show the loading indicator
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        isLoading = false;
        isExpanded = !isExpanded;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Card(
      margin: EdgeInsets.all(screenWidth * 0.04),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(screenWidth * 0.08),
        side: BorderSide(
            color: Colors.blue.shade300, width: screenWidth * 0.01),
      ),
      elevation: 8.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(
                top: Radius.circular(screenWidth * 0.08)), // 8% عرض الشاشة
            child: Image.network(
              '${ServerConfiguration.domainNameServer}/${widget.rest.image}',
              width: double.infinity,
              height: screenHeight * 0.25, // 25% من الطول
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(screenWidth * 0.04), // 4% من العرض
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.rest.name,
                      style: TextStyle(
                        fontSize: screenWidth * 0.06, // 6% عرض الشاشة
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          right: screenWidth *
                              0.02), // إزاحة القلب قليلاً عن الحافة
                      child: Obx(() => FavoriteButton(
                            isFavorite: favoriterestController.isrestFavorite(widget.rest.id),
                            iconSize: 80.0,
                            valueChanged: (isFavorite) async {
                              if (isFavorite) {
                                await favoriterestController.toggleFavorite(
                                    'restaurant', widget.rest.id);
                              } else {
                                await removeFavoriteController.toggleFavorite(
                                    'restaurant', widget.rest.id);
                              }
                            },
                          )),
                    ),
                  ],
                ),
                SizedBox(
                    height: screenHeight * 0.01), // 1% من الطول كمساحة فارغة
                Row(
                  children: [
                    const Icon(Icons.location_on, ),
                    SizedBox(width: screenWidth * 0.02), // 2% من العرض كفراغ
                    Text(
                      widget.rest.location,
                      style: TextStyle(
                          fontSize: screenWidth * 0.04,
                        ), // 4% من العرض
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.01),

                Text(
                  'type of food is ${widget.rest.type}',
                  style: TextStyle(
                      fontSize: screenWidth * 0.04,
                     ), // 4% من العرض
                ),
                SizedBox(
                    height: screenHeight * 0.01), // 1% من الطول كمساحة فارغة
                // إضافة النص الذي يظهر عند التوسيع
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isExpanded) ...[
                        SizedBox(
                            height: screenHeight *
                                0.01), // 1% من الطول كمساحة فارغة
                        Text('The number of tables: ${widget.rest.tableCount}'),
                        SizedBox(
                            height: screenHeight *
                                0.01), // 1% من الطول كمساحة فارغة
                        Text('Description: ${widget.rest.description}'),
                      ],
                    ],
                  ),
                ),
                // زر التوسيع في الأسفل
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.02),
                  child: ElevatedButton(
                    onPressed: _toggleExpanded,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            screenWidth * 0.04), // 4% من عرض الشاشة
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.015), // 1.5% من الطول
                      child: Center(
                        child: Text(
                          isExpanded
                              ? 'Hide details'
                              : 'Click here to see details',
                          style: TextStyle(
                              fontSize: screenWidth * 0.04,
                              color: Colors.black), // 4% من العرض
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
