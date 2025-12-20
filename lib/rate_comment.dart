import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';

import 'config/config_server.dart';

class RateTripController extends GetxController {
  var rating = 1.0.obs;
  late SecureStorage storage;

  @override
  void onInit() {
    super.onInit();
    storage = SecureStorage();
  }

  Future<bool> rateTrip(int tripId) async {
    final token = await _getToken();

    if (token == null) {
      Get.snackbar('Error', 'User is not authenticated');
      return false;
    }

    final response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/rateBooking/$tripId'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'rate': rating.value}),
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      print('Failed with status code: ${response.statusCode}');
      print('Response body: ${response.body}');
      return false;
    }
  }

  Future<bool> addComment(int tripId, String comment) async {
    final token = await _getToken();

    if (token == null) {
      Get.snackbar('Error', 'User is not authenticated');
      return false;
    }

    try {
      final response = await http.post(
        Uri.parse('${ServerConfiguration.domainNameServer}/api/user/commentBooking/$tripId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'comment': comment}),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        print('Failed with status code: ${response.statusCode}');
        print('Response body: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error occurred while adding comment: $e');
      return false;
    }
  }

  Future<String?> _getToken() async {
    try {
      final token = await storage.read('token');
      if (token == null) {
        print('Token is null');
      }
      return token;
    } catch (e) {
      print('Error retrieving token: $e');
      return null;
    }
  }
}
