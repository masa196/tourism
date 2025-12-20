import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/EssActivity.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../config/config_server.dart';

class ActivityCardView1 extends StatelessWidget {
  final AllActivity essActivity;
  final VoidCallback onTap;

  ActivityCardView1({super.key, required this.essActivity, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        margin: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.blue.shade300, width: 2.0),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.cyan.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 35, // يمكنك ضبط هذا الحجم وفقاً لاحتياجاتك
                    backgroundImage: NetworkImage(
                      '${ServerConfiguration.domainNameServer}/${essActivity.photo}', // ضع رابط الصورة هنا
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      essActivity.name,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "Location: ${essActivity.location}",
                    style: TextStyle(fontSize: 13,),
                  ),
                ],
              ),
              Row(

                children: [
                  Icon(Icons.monetization_on, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "price: ${essActivity.price}",
                    style: TextStyle(fontSize: 13,),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "Start at: ${DateFormat('yyyy-MM-dd HH:mm').format(essActivity.activityStartTime)}",
                    style: TextStyle(fontSize: 13,),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "End at: ${DateFormat('yyyy-MM-dd HH:mm').format(essActivity.activityEndTime)}",
                    style: TextStyle(fontSize: 13,),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.description, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Flexible(
                    child: Text(
                      "Description: ${essActivity.description}",
                      style: TextStyle(fontSize: 13,),
                      maxLines: null, // Allows text to span multiple lines
                      overflow: TextOverflow.visible, // Text will be visible
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

}

class ActitityCardView2 extends StatelessWidget {
  final AllActivity nonEssActivity;
  final VoidCallback onTap;
  final VoidCallback onLongPressCallback;

  ActitityCardView2({
    Key? key,
    required this.nonEssActivity,
    required this.onTap,
    required this.onLongPressCallback,
  }) : super(key: key);

  final RxBool isSelected = RxBool(false);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        isSelected.toggle();
        onLongPressCallback();
      },
      child: Obx(
        () => Container(
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.only(top: 10,left: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected.value ? Colors.black : Colors.blue.shade300,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(8.0),
            color: isSelected.value
                ? Colors.grey.withOpacity(0.5)
                : Colors.white,
            boxShadow:
                isSelected.value ? [BoxShadow(color: Colors.grey, blurRadius: 5)] : [],
          ),
          height: MediaQuery.of(context).size.height * 0.35,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 5.0, left: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30, // يمكنك ضبط هذا الحجم وفقاً لاحتياجاتك
                      backgroundImage: NetworkImage(
                        '${ServerConfiguration.domainNameServer}/${nonEssActivity.photo}', // ضع رابط الصورة هنا
                      ),
                    ),
                    Text(
                      nonEssActivity.name,
                      style: TextStyle(color: Colors.black, fontSize: 15),
                    ),

                  ],
                ),
              ),
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "Location: ${nonEssActivity.location}",
                    style: TextStyle(fontSize: 13,),
                  ),
                ],
              ),
              Row(

                children: [
                  Icon(Icons.monetization_on, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "price: ${nonEssActivity.price}",
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "Start at: ${DateFormat('yyyy-MM-dd HH:mm').format(nonEssActivity.activityStartTime)}",
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Text(
                    "End at: ${DateFormat('yyyy-MM-dd HH:mm').format(nonEssActivity.activityEndTime)}",
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.description, color: Colors.blueAccent),
                  SizedBox(width: 10.w),
                  Flexible(
                    child: Text(
                      "Description: ${nonEssActivity.description}",
                      style: TextStyle(fontSize: 13),
                      maxLines: null, // Allows text to span multiple lines
                      overflow: TextOverflow.visible, // Text will be visible
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
