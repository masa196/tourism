import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/favourites/add_to_fav/add_to_fav_controller.dart';
import 'package:flutter_application_1/favourites/get_all_fav/get_all_fav_controller.dart';
import 'package:flutter_application_1/favourites/get_all_fav/get_all_fav_model.dart';
import 'package:flutter_application_1/favourites/get_all_fav/get_all_fav_service.dart';
import 'package:flutter_application_1/favourites/remove_from_fav/remove_from_fav_controller.dart';
import 'package:get/get.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AllFavoritesController controller = Get.put(AllFavoritesController());
    final FavoriteController favoriteController = Get.put(FavoriteController());
    final RemoveFavoriteController removefavoriteController =
        Get.put(RemoveFavoriteController());

    return Scaffold(
      appBar: AppBar(
         backgroundColor:  Colors.blue.shade300,
        title: const Text(
          'Favorites',
          style: TextStyle(color: Colors.white, fontFamily: 'Schuyler'),
          
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.favoriteList.isEmpty) {
          return const Center(
            child: Text(
              'No items yet',
              style: TextStyle(fontSize: 18.0, color: Colors.grey),
            ),
          );
        } else {
          return ListView.builder(
            itemCount: controller.favoriteList.length,
            itemBuilder: (context, index) {
              var item = controller.favoriteList[index];
              String itemType;
              IconData itemIcon;
              String detailsRoute;

              if (item.flightName != null) {
                itemType = 'Trip';
                itemIcon = Icons.flight_takeoff;
                detailsRoute = '/activity';
              } else if (item.type != null) {
                itemType = 'Restaurant';
                itemIcon = Icons.restaurant;
                detailsRoute = '/Rest';
              } else {
                itemType = 'Hotel';
                itemIcon = Icons.hotel;
                detailsRoute = '/Hotel';
              }

              return Card(
                margin: const EdgeInsets.symmetric(
                    vertical: 10.0, horizontal: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                elevation: 40,
                child: SizedBox(
                  height: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 6.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30.0),
                            child: Image.network(
                              '${ServerConfiguration.domainNameServer}/${item.image}',
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 6.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.0,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on,
                                      size: 10,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Text(
                                        item.location,
                                        style: const TextStyle(
                                          fontSize: 10.0,
                                          color: Colors.grey,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    Icon(
                                      itemIcon,
                                      size: 10,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      itemType,
                                      style: const TextStyle(
                                        fontSize: 10.0,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () async {
                                  await removefavoriteController.toggleFavorite(
                                      itemType.toLowerCase(), item.id);
                                  controller.favoriteList.removeAt(
                                      index); // إزالة العنصر من القائمة
                                },
                              ),
                              const SizedBox(height: 25),
                              TextButton(
                                onPressed: () {
                                  Get.toNamed(detailsRoute, arguments: {
                                    'id': item.id,
                                    'name': item.name,
                                  });
                                },
                                child: const Text(
                                  'Show Details',
                                  style: TextStyle(color: Colors.blue,fontSize: 9),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
