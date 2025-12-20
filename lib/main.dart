import 'package:flutter/material.dart';
import 'package:flutter_application_1/routes+bottom_bar/bottom_bar_bindings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'favourites/add_to_fav/add_to_favourite_binding.dart';
import 'notification_service.dart';
import 'routes+bottom_bar/routes.dart';
import 'splash/splash_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  print('Firebase initialized');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        // Initialize notification service with context
        NotificationService.initialize(context);

        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: '/splash',
          getPages: AppPage.routes,
          initialBinding: BindingsBuilder(() {
            SplashBinding().dependencies();
            InitialBindings().dependencies();
          }),
        );
      },
    );
  }
}
