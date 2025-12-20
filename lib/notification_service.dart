import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:http/http.dart' as http;

import 'config/config_server.dart';

class NotificationService {
  static Future<void> initialize(BuildContext context) async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print('User granted permission: ${settings.authorizationStatus}');

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      String? token = await messaging.getToken();
      print('Firebase Messaging Token: $token');
      if (token != null) {
        await _sendTokenToServerWhenReady(token);
      }
    }

    // Listening for messages while the app is in foreground
    // BottomSheet for notification display
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Received a message in the foreground: ${message.messageId}');

      // Handling the message
      if (message.notification != null) {
        print('Message has a notification: ${message.notification?.title}');

        // Show a BottomSheet when a message is received while the app is in the foreground
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return Container(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.notification!.title ?? 'Notification',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    message.notification!.body ?? 'No body',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text('OK'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Message clicked!');
      // Handle click event
    });
  }

  static Future<void> _sendTokenToServerWhenReady(String deviceToken) async {
    SecureStorage secureStorage = SecureStorage();

    // مراقبة SecureStorage حتى يتم حفظ user_token
    Future<void> waitForUserToken() async {
      String? userToken = await secureStorage.read('token');
      while (userToken == null) {
        await Future.delayed(Duration(seconds: 1));
        userToken = await secureStorage.read('token');
      }
      await _sendTokenToServer(userToken, deviceToken);
    }

    await waitForUserToken();
  }

  static Future<void> _sendTokenToServer(String userToken, String deviceToken) async {
    const String url = '${ServerConfiguration.domainNameServer}/api/user/create_device_token';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $userToken',
        },
        body: json.encode({'device_token': deviceToken}),
      );

      if (response.statusCode == 200) {
        print('Device token added successfully.');
      } else {
        print('Failed to add device token: ${response.body}');
      }
    } catch (e) {
      print('Error sending device token to server: $e');
    }
  }
}
