import 'package:flutter/material.dart';
import 'package:flutter_application_1/splash/splash_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Splash extends StatelessWidget {
  Splash({super.key});

  @override
  Widget build(BuildContext context) {
    final SplashController controller = Get.find<SplashController>();
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              SizedBox(
                height: 230,
              ),
              Image.asset(
                'assets/images/pic4.png',
                height: 250.h,
                width: 150.w,
                fit: BoxFit.contain,
              ),
              Text(
                'journey Mate',
                style: TextStyle(
                  fontSize: 30.sp,
                  color: Colors.cyan,
                  fontFamily: 'Schuyler',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
