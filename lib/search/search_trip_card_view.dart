import 'package:favorite_button/favorite_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';
import 'package:flutter_application_1/favourites/remove_from_fav/remove_from_fav_controller.dart';
import 'package:flutter_application_1/map.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../config/config_server.dart';
import '../homepage/trip_model_search.dart';
import '../rate_comment.dart';

class SearchTripCardView extends StatelessWidget {
  final TripsS trips;
  final Function() onPressed;

  SearchTripCardView({super.key, required this.trips, required this.onPressed});

  final FavoriteController favoriteController = Get.find();
  final RemoveFavoriteController removeFavoriteController = Get.find();
  final RateTripController controller = Get.put(RateTripController());
  final RxBool isExpanded = false.obs;
  final RxString errorMessage = ''.obs;
  final FavoriteTripController favoritetripController = Get.find();

  void _toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () {
        Get.toNamed('/activity', arguments: {'id': trips.id});
      },
      child: Card(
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
                  top: Radius.circular(screenWidth * 0.08)),
              child: Image.network(
                '${ServerConfiguration.domainNameServer}/${trips.image}', // يمكنك استبدال الرابط بصورة فعلية
                width: double.infinity,
                height: screenHeight * 0.25,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(screenWidth * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        trips.flightName,
                        style: TextStyle(
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: screenWidth * 0.02),
                        child: Obx(() => FavoriteButton(
                              isFavorite: favoritetripController
                                  .istripFavorite(trips.id),
                              iconSize: 50.0,
                              valueChanged: (isFavorite) async {
                                if (isFavorite) {
                                  await favoritetripController.toggleFavorite(
                                      'trip', trips.id);
                                } else {
                                  await removeFavoriteController.toggleFavorite(
                                      'trip', trips.id);
                                }
                              },
                            )),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Row(
                    children: [
                      Text(
                        'location :${trips.location}',
                        style: TextStyle(
                          fontSize: screenWidth * 0.04,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Text(
                    'Price: \$${trips.priceNonOptionalActivities}',
                    style: TextStyle(
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Text(
                    "Start at : ${DateFormat('yyyy-MM-dd HH:mm').format(trips.tripStartDate)}",
                    style: TextStyle(
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Text(
                    'End at   : ${DateFormat('yyyy-MM-dd HH:mm').format(trips.tripEndDate)}',
                    style: TextStyle(
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  // New Container for Activities
                  Container(
                    padding: EdgeInsets.symmetric(
                        vertical: screenHeight * 0.02,
                        horizontal: screenWidth * 0.04),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MapPage(tripId: trips.id),
                            ));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade300,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(screenWidth * 0.04),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: screenHeight * 0.015),
                        child: Center(
                          child: Text(
                            'Click here to see activities on map',
                            style: TextStyle(
                                fontSize: screenWidth * 0.04,
                                color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          showRatingDialog(context, trips.id);
                        },
                        icon: const Icon(Icons.star, color: Colors.yellow),
                        label: const Text('Rate the trip'),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade300),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () {
                          showCommentDialog(context, trips.id);
                        },
                        icon: const Icon(
                          Icons.comment,
                        ),
                        label: const Text('Add a comment'),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade300),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          _shareTrip();
                        },
                        label: const Text("share the trip"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade300),
                        icon: const Icon(Icons.share),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () {
                          Get.toNamed('/chat/${trips.adminId}');
                        },
                        icon: const Icon(Icons.share),
                        label: const Text("chat with Admin"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade300),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _shareTrip() {
    final String tripLink = 'myapp://trip/${trips.id}';
    final String message = '''
🌍 **Trip Details:**
✈️ **Flight Name:** ${trips.flightName}
📍 **Location:** ${trips.location}
💰 **Price:** \$${trips.priceNonOptionalActivities}
🕒 **Start:** ${DateFormat('yyyy-MM-dd HH:mm').format(trips.tripStartDate)}
🕒 **End:** ${DateFormat('yyyy-MM-dd HH:mm').format(trips.tripEndDate)}

✨ Join me on this amazing trip!
🔗 **Trip Link:** $tripLink
''';

    Share.share(message, subject: 'Check out this trip!');
  }

  void showCommentDialog(BuildContext context, int tripId) {
    TextEditingController commentController = TextEditingController();
    errorMessage.value = '';
    Get.defaultDialog(
      title: 'Add your comment',
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 7,
          ),
          TextField(
            controller: commentController,
            decoration: const InputDecoration(
              labelText: 'Your comment',
              border: OutlineInputBorder(),
            ),
            maxLines: 2,
          ),
          Obx(() => errorMessage.value.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                  ),
                )
              : const SizedBox.shrink()),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              if (commentController.text.isEmpty) {
                errorMessage.value = 'Please enter a comment';
              } else if (commentController.text.length < 10) {
                errorMessage.value =
                    'Please enter a comment of at least 10 characters';
                return;
              }

              final result =
                  await controller.addComment(tripId, commentController.text);
              if (result) {
                Get.back();
                Get.snackbar('Success', 'Comment added successfully');
              } else {
                Get.snackbar('Failed',
                    'You must book the trip first to add your comment');
              }
            },
            child: const Text('Send comment'),
          ),
        ],
      ),
    ).then((_) {
      commentController.clear();
    });
  }

  void showRatingDialog(BuildContext context, int tripId) {
    controller.rating.value = 0;
    Get.defaultDialog(
      title: 'Rate Trip',
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Rate this trip'),
          const SizedBox(height: 20),
          Obx(() => RatingBar.builder(
                initialRating: controller.rating.value,
                minRating: 1,
                maxRating: 5,
                direction: Axis.horizontal,
                itemCount: 5,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) => const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                onRatingUpdate: (rating) {
                  controller.rating.value = rating;
                },
              )),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              if (controller.rating.value == 0) {
                Get.snackbar('Please click to rate',
                    'You have not selected any rating yet');
                return;
              }
              final result = await controller.rateTrip(tripId);
              if (result) {
                Get.back();
                Get.snackbar('Success', 'Rating submitted successfully');
              } else {
                Get.snackbar(
                    'Failed', 'You must book the trip first to rate it');
              }
            },
            child: const Text('Submit Rating'),
          ),
        ],
      ),
    ).then((_) {
      controller.rating.value = 0;
    });
  }
}
