import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/activity_details/activity_details_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constant.dart';

class ActivityDetailsView extends StatelessWidget {
  const ActivityDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    ActivityDetailsController controller = Get.find();
    const String baseUrl = ServerConfiguration.domainNameServer;
    final String activityName = Get.arguments['name'];
    return SafeArea(
      child: Container(
        decoration: gradientBackground,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Obx(() {
            if (controller.isLoading.isTrue) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.activityDetails == null) {
              return Center(child: Text("No activity details available"));
            }

            final String fullImageUrl =
                '$baseUrl/${controller.activityDetails!.photo}';

            return Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.4,
                  child: Image.network(
                    fullImageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                buttonArrow(context),
                scroll(controller, context, activityName),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget buttonArrow(BuildContext context) {
    double size = 50.0; // Set the size for the circular button
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          clipBehavior: Clip.hardEdge,
          height: size,
          width: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withOpacity(0.5),
          ),
          child: Center(
            child: Icon(
              Icons.arrow_back_ios,
              size: 20,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget scroll(ActivityDetailsController controller, BuildContext context, String activityName) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 1.0,
      minChildSize: 0.6,
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 5,
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(50),
              topRight: Radius.circular(50),
            ),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 5.h,
                        width: 35.w,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  activityName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 15.h),
                  child: Divider(
                    height: 4.h,
                    color: Colors.black26,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.description, color: Colors.blueAccent),
                    SizedBox(width: 10.w),
                    Text(
                      'Description:',
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 25.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  controller.activityDetails!.description,
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  children: [
                    Icon(Icons.access_time, color: Colors.blueAccent),
                    SizedBox(width: 10.w),
                    Text(
                      'Date and Time:',
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  '${controller.activityDetails!.activityStartTime.toString()} - ${controller.activityDetails!.activityEndTime.toString()}',
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.blueAccent),
                    SizedBox(width: 10.w),
                    Text(
                      'Location:',
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  controller.activityDetails!.location,
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  children: [
                    Icon(Icons.monetization_on, color: Colors.blueAccent),
                    SizedBox(width: 10.w),
                    Text(
                      'Price per Person:',
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  '${controller.activityDetails!.price}',
                  style: TextStyle(
                    fontSize: 21.sp,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(
                  height: 25.h,
                ),


              ],
            ),
          ),
        );
      },
    );
  }
}
