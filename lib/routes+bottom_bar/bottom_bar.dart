import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_application_1/Reservation/get_all_reserves/get_all_binding.dart';
import 'package:flutter_application_1/Reservation/get_all_reserves/reservation_view.dart';
import 'package:flutter_application_1/search/search_view.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import '../homepage/home_view.dart';
import '../search/search_controller.dart';
import 'bottom_bar_controller.dart';

class BottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final BottomBarController controller = Get.find();
    return GetBuilder<BottomBarController>(builder: (context) {
      return Scaffold(
        body: IndexedStack(
          index: controller.tabIndex,
          children: [
            Navigator(
              key: Get.nestedKey(1),
              onGenerateRoute: (settings) {
                return GetPageRoute(
                  settings: settings,
                  page: () => HomePage(),
                );
              },
            ),
            controller.tabIndex == 1
                ? Navigator(
              key: Get.nestedKey(2),
              onGenerateRoute: (settings) {
                return GetPageRoute(
                  settings: settings,
                  page: () => Reservation(),
                  binding: GetReserveBinding(),
                );
              },
            )
                : Container(),
            Navigator(
              key: Get.nestedKey(3),
              onGenerateRoute: (settings) {
                return GetPageRoute(
                  settings: settings,
                  page: () => SearchView(),
                );
              },
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.tabIndex,
          onTap: (index) {
            if (index == 1) {
              print('Button Reservations Pressed');
            } else if (index == 2) {
              print('Search Button Pressed');
              // تحديث صفحة البحث
              Get.find<SearchController1>().loadAllTrips();
            } else {
              print('Other Button Pressed');
            }
            controller.changeTabIndex(index);
          },
          items: [
            _bottombarItem(IconlyBold.home, 'home_view'),
            _bottombarItem(IconlyBold.document, 'reservation'),
            _bottombarItem(IconlyBold.search, 'search'),
          ],
        ),
      );
    });
  }

  BottomNavigationBarItem _bottombarItem(IconData icon, String label) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      label: label,
    );
  }
}
