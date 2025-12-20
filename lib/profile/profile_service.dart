import 'dart:convert';
import 'dart:io';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';

class UserProfile {
  String name;
  String email;
  String phone_number;
  String gender;
  String nationality;
  int age;
  int balance;

  UserProfile({
    required this.name,
    required this.email,
    required this.phone_number,
    required this.gender,
    required this.nationality,
    required this.age,
    required this.balance,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'],
      email: json['email'],
      phone_number: json['phone_number'],
      gender: json['gender'],
      nationality: json['nationality'],
      age: json['age'],
      balance: json['balance'],
    );
  }
}

Future<UserProfile> fetchUserProfile(String token) async {
  final response = await http.get(
    Uri.parse('${ServerConfiguration.domainNameServer}/api/user/index'),
    headers: {
      'Authorization': 'Bearer $token',
    },
  );
  if (response.statusCode == 200) {
    final Map<String, dynamic> responseData = jsonDecode(response.body)['userprofile'];
    return UserProfile.fromJson(responseData);
  } else {
    throw Exception('Failed to load profile');
  }
}

Future<UserProfile> updateUserProfile(String token, UserProfile updatedProfile) async {
  final response = await http.post(
    Uri.parse('${ServerConfiguration.domainNameServer}/api/user/update'),
    headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'name': updatedProfile.name,
      'email': updatedProfile.email,
      'phoneNumber': updatedProfile.phone_number,
      'gender': updatedProfile.gender,
      'nationality': updatedProfile.nationality,
      'age': updatedProfile.age,
    }),
  );

  if (response.statusCode == 200) {
    return updatedProfile;
  } else {
    throw Exception('Failed to update profile');
  }
}

