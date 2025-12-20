import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/routes+bottom_bar/routes.dart';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../homepage/home_view.dart';
import '../notification_service.dart';
import '../splash/native_service/secure_storage.dart';
import 'user_information.dart';

// String loginToken = '';
var token;
Future<Map<String, dynamic>> Loginfun(
    BuildContext context, String email, String password) async {
  var response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/Login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(<String, String>{
        "email": email,
        "password": password,
      }));

  if (response.statusCode == 200) {
    // print("the token is ${response.body}");
    Map<String, dynamic> data = jsonDecode(response.body);
    print("the token is ${response.body}");
    // loginToken = data['data']['token'];
    token = data['token'];

    UserInformation.userToken = token;
    print('tttt');
    print(UserInformation.userToken);
    SecureStorage storage = SecureStorage();
    await storage.save('token', UserInformation.userToken);
    //await NotificationService.initialize(Get.context!);
    Get.offAllNamed(AppPage.bottom_bar);
    return {'success': true, ...data};
  } else {
    print('Error ${response.body}');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'cannot log in wrong email or password',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red, // تغيير لون الخلفية
        behavior: SnackBarBehavior.floating, // تغيير الشكل إلى عائم
        shape: RoundedRectangleBorder(
          // تغيير شكل الحواف
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
    return {'success': false};
  }
}
