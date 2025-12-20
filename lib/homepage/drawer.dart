import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../favourites/get_all_fav/get_all_fav_page.dart';
import '../my_trip/choose_trip.dart';
import '../weather/weather_view.dart';
import '../logout/logout_view.dart';
import '../profile/profile_view.dart';

class DrawerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text("Settings",
                  style: TextStyle(color: Colors.lightBlue, fontSize: 25)),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.only(top: 20),
                children: [
                  ListTile(
                    title: Text('Profile'),
                    leading: Icon(Icons.account_circle),
                    onTap: () {
                      Get.to(() => ProfilePage());
                    },
                  ),


                  ListTile(
                    title: Text('Favourite'),
                    leading: Icon(Icons.favorite_border_outlined),
                    onTap: () {
                      Get.to(() => FavoritesPage());
                    },
                  ),
                  ListTile(
                    title: Text('My Trips'),
                    leading: Icon(Icons.flight),
                    onTap: () {
                      Get.to(() => CustomTripsPage());
                    },
                  ),
                  Logout(),
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 20),
                      child: Text(
                        "© Journey Mate 2024",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
