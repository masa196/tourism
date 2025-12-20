import 'dart:async';
import 'dart:convert';

import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/routes+bottom_bar/routes.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../homepage/home_view.dart';
import '../login/user_information.dart';
import '../notification_service.dart';
import '../splash/native_service/secure_storage.dart';

var token;
String errorMessage = '';
// String signuptoken = '';
Future<Map<String, dynamic>> Signupfun(
    String name,
    String email,
    String password,
    String passwordConfirmation,
    String phoneNumber,
    String age,
    String nationality,
    String gender) async {
  var response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/register'),
      headers: {
        "Accept": "application/json"
      },
      body: <String, String>{
        "name": name,
        "email": email,
        "password": password,
        'password_confirmation': passwordConfirmation,
        "phone_number": phoneNumber,
        "age": age,
        "nationality": nationality,
        "gender": gender,
      });

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);
    //token = data['token'];
    print("the token is ${response.body}");
    // signuptoken = data['data']['token'];
    token = data['access_token'];

    UserInformation.userToken = token;
    print('tttt2');
    print(UserInformation.userToken);
    SecureStorage storage = SecureStorage();
    await storage.save('token', UserInformation.userToken);
    await NotificationService.initialize(Get.context!);
    Get.offAllNamed(AppPage.bottom_bar);

    return {'success': true, ...data};
  } else if (response.statusCode == 422) {
    Map<String, dynamic> errorData = jsonDecode(response.body);

    if (errorData.containsKey('email')) {
      errorMessage += errorData['email'][0] + '\n';
      print('Error ${response.body}');
    }

    if (errorData.containsKey('phone_number')) {
      errorMessage += errorData['phone_number'][0] + '\n';
      print('Error ${response.body}');
    }

    throw Exception(errorMessage);
  } else {
    print('Error ${response.body}');
    throw Exception('There is an error ${response.statusCode}');
  }
}
