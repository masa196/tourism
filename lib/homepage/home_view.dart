import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constant.dart';
import '../weather/weather_view.dart';
import 'drawer.dart';
import 'home_custom.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> images = [
      'assets/images/pic3.jpg',
    ];
    final RxInt currentIndex = 0.obs;

    Timer.periodic(const Duration(seconds: 10), (Timer timer) {
      if (currentIndex.value < images.length - 1) {
        currentIndex.value++;
      } else {
        currentIndex.value = 0;
      }
    });

    return SafeArea(
        child: Container(
        decoration: gradientBackground,
        child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50.0),
    child: AppBar(
    iconTheme: const IconThemeData(color: Colors.blue),
    backgroundColor: Colors.white,
    title: const Text(
    'Journey Mate',
    style: TextStyle(
    fontFamily: 'Roboto-Medium',
    color: Colors.blue,
    ),
    ),
    centerTitle: true,
    ),
    ),
    drawer: DrawerPage(),
    body: SingleChildScrollView(
    child: Column(
    children: [
    Obx(() => AnimatedSwitcher(
    duration: const Duration(seconds: 15),
    child: ClipPath(
    clipper: MyCustomClipper(),
    child: SizedBox(
    key: Key(images[currentIndex.value]),
    width: double.infinity,
    height: 230,
    child: Image.asset(
    images[currentIndex.value],
    fit: BoxFit.cover,
    ),
    ),
    ),
    transitionBuilder:
    (Widget child, Animation<double> animation) {
    return FadeTransition(
    opacity: animation,
    child: child,
    );
    },
    )),
    const SizedBox(height: 10.0),
    GridView.count(
    crossAxisCount: 2,
    mainAxisSpacing: 10.0,
    crossAxisSpacing: 10.0,
    padding: const EdgeInsets.all(10.0),
    shrinkWrap: true, // يسمح للشبكة بالانكماش داخل الـ Column
    physics: const NeverScrollableScrollPhysics(), // تعطيل التمرير الفردي للشبكة
    children: [
    _buildOptionCard(
    context,
    icon: Icons.explore,
    label: "Trips",
    image: 'assets/images/map_1595818.png',
    onTap: () {
    Get.toNamed('/trip_page');
    },
    ),
    _buildOptionCard(
    context,
    icon: Icons.sunny_snowing,
    label: "Weather",
    image: 'assets/images/snowy_2044064.png',
    onTap: () {
    Get.to(WeatherPage());
    },
    ),
    _buildOptionCard(
    context,
    icon: Icons.restaurant,
    label: "Restaurants",
    image: 'assets/images/restaurant_12362570.png',
    onTap: () {
    Get.toNamed("/Rest");
    },
    ),
    _buildOptionCard(
    context,
    icon: Icons.holiday_village,
    label: "Hotels",
      image: 'assets/images/hotels.png',
      onTap: () {
        Get.toNamed("/Hotel");
      },
    ),
    ],
    ),
    ],
    ),
    ),
        ),
        ),
    );
  }

  Widget _buildOptionCard(BuildContext context,
      {required IconData icon,
        required String label,
        required VoidCallback onTap,
        required String image}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30.0),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10.0,
              offset: Offset(0, 5),
            ),
          ],
          border: Border.all(color: Colors.blue, width: 2),
        ),
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image, width: 80, height: 80, fit: BoxFit.contain),
            const SizedBox(height: 8.0),
            Text(label,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}