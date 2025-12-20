import 'package:flutter_application_1/Hotels/hotel_binding.dart';
import 'package:flutter_application_1/Hotels/hotel_view.dart';
import 'package:flutter_application_1/activities/non_optional_activity/ess_activities_view.dart';
import 'package:flutter_application_1/activities/non_optional_activity/ess_activity_binding.dart';
import 'package:flutter_application_1/activities/optional_activity/non_ess_activites_view.dart';
import 'package:flutter_application_1/activities/optional_activity/non_ess_activity_binding.dart';
import 'package:flutter_application_1/activity_details/activity_details_binding.dart';
import 'package:flutter_application_1/homepage/home_view.dart';
import 'package:flutter_application_1/homepage/trips_view.dart';
import 'package:flutter_application_1/login/login_page.dart';
import 'package:flutter_application_1/routes+bottom_bar/bottom_bar_bindings.dart';
import 'package:flutter_application_1/splash/splash_binding.dart';
import 'package:flutter_application_1/splash/splash_view.dart';
import 'package:flutter_application_1/activity_details/activity_details_view.dart';
import 'package:get/get.dart';
import '../Resturants/rest_bindings.dart';
import '../Resturants/resturants_view.dart';
import '../chat/chat_screen.dart';
import '../homepage/trip_binding.dart';
import 'bottom_bar.dart';

class AppPage {
  static final routes = [
    GetPage(
      name: '/splash',
      page: () => Splash(),
      binding: SplashBinding(),
    ),
    GetPage(name: bottom_bar, page: () => BottomBar(), bindings: [
      BottomBarBinding(),
    ]),
    GetPage(name: home_view, page: () => HomePage()),
    GetPage(
        name: trip_page,
        page: () => TripsPage(),
        binding: TripBinding()),
    GetPage(
        name: activity,
        page: () => Activities(),
        binding: EssActivityBinding()),
    GetPage(
        name: oActivity,
        page: () => NonEssActivities(),
        binding: NonEssActivityBinding()),
    GetPage(
      name: activityDetails,
      page: () => ActivityDetailsView(),
      binding: ActivityDetailsBinding(),
    ),
    GetPage(
      name: activityDetails,
      page: () => ActivityDetailsView(),
      binding: ActivityDetailsBinding(),
    ),
    GetPage(
      name: logIn,
      page: () => LoginPage(),
    ),
    GetPage(
      name: hotel,
      page: () => HotelScreen(),
      binding: HotelBinding(),
    ),
    GetPage(
      name: rest,
      page: () => RestScreen(),
      binding: RestBinding(),
    ),
    GetPage(
      name: '/chat/:adminId',
      page: () => ChatScreen(adminId: int.parse(Get.parameters['adminId']!)),
    ),
  ];
  static getbottom_bar() => bottom_bar;
  static gethome_view() => home_view;
  static gettrip_page() => trip_page;
  static getreservation() => reservation;
  static getactivity() => activity;
  static getintro_screen() => intro_screen;
  static getsplash() => splash;
  static getLogin() => logIn;
  static Hotel() => hotel;
  static Rest() => rest;
  static Chat() => chat;

  static String bottom_bar = '/';
  static String home_view = '/home_view';
  static String trip_page = '/trip_page';
  static String reservation = '/reservation';
  static String activity = '/activity';
  static String intro_screen = '/intro_screen';
  static String splash = '/splash';
  static String oActivity = '/o_activity';
  static String activityDetails = '/activityDetails';
  static String logIn = '/logIn';
  static String hotel = '/Hotel';
  static String rest = '/Rest';
  static String chat = '/chat/:adminId';
}
