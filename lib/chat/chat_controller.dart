import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../splash/native_service/secure_storage.dart';
import 'package:flutter_application_1/config/config_server.dart';

class ChatController extends GetxController {
  var messages = <dynamic>[].obs;
  var messageController = TextEditingController();
  late int adminId;
  SecureStorage storage = SecureStorage();
  String? token;
  late PusherChannelsFlutter pusher;
  late PusherChannel channel;
  int _lastMessageId = 0;

  ChatController(this.adminId);

  @override
  void onInit() {
    super.onInit();
    fetchTokenAndInitialize();
  }

  @override
  void onClose() {
    pusher.disconnect();
    super.onClose();
  }

  String _convertToSyriaTime(String? utcTime) {
    if (utcTime == null) return 'Time not available';
    DateTime utcDateTime = DateTime.parse(utcTime).toUtc();
    DateTime syriaDateTime = utcDateTime.add(Duration(hours: 3));
    return DateFormat('hh:mm a').format(syriaDateTime);
  }

  Future<void> fetchTokenAndInitialize() async {
    token = await storage.read('token');
    if (token != null) {
      pusher = PusherChannelsFlutter.getInstance();
      await initializePusher();
      fetchMessages();
    } else {
      print("Token is null");
    }
  }

  Future<void> initializePusher() async {
    try {
      await pusher.init(
        apiKey: '8b44ad4c030b174a688b',
        cluster: 'mt1',
        onConnectionStateChange: onConnectionStateChange,
        onError: onError,
        onSubscriptionSucceeded: onSubscriptionSucceeded,
        onEvent: onEvent,
        onSubscriptionError: onSubscriptionError,
        onDecryptionFailure: onDecryptionFailure,
        onMemberAdded: onMemberAdded,
        onMemberRemoved: onMemberRemoved,
        onSubscriptionCount: onSubscriptionCount,
      );

      int userId = await getUserId();
      String channelName = 'conversation.${min(adminId, userId)}.${max(adminId, userId)}';
      channel = await pusher.subscribe(channelName: channelName);
      pusher.connect();
      print("Pusher initialized and connected to $channelName");
    } catch (e) {
      print("Error initializing Pusher: $e");
    }
  }

  void onEvent(PusherEvent event) {
    print("Received Event: ${event.eventName}");

    if (event.data != null && event.data.isNotEmpty) {
      final data = jsonDecode(event.data);
      print("Event Data: $data");

      if (data.containsKey('message') && data.containsKey('sender_name') && data.containsKey('sender_type')) {
        print("Message: ${data['message']}");
        print("Sender Name: ${data['sender_name']}");
        print("Sender Type: ${data['sender_type']}");

        if (data['sender_type'] == 'admin') {
          var messageData = {
            'message': data['message'],
            'sender_name': data['sender_name'],
            'sender_type': data['sender_type'],
            'created_at': _convertToSyriaTime(DateTime.now().toIso8601String()),
          };
            messages.add(messageData);
            messages.refresh(); // تحديث واجهة المستخدم

        } else {
          print("Received message is not from admin");
        }
      } else {
        print("Received data does not contain required fields");
      }
    } else {
      print("Received empty data or null");
    }
  }




  Future<int> getUserId() async {
    if (token == null) {
      throw Exception("Token is null");
    }
    Map<String, dynamic> decodedToken = JwtDecoder.decode(token!);
    print("Decoded Token: $decodedToken");

    if (decodedToken.containsKey('sub')) {

      if (decodedToken['sub'] is String) {
        return int.parse(decodedToken['sub']);
      } else if (decodedToken['sub'] is int) {
        return decodedToken['sub'];
      } else {
        throw Exception("user_id is neither String nor int");
      }
    } else {
      throw Exception("user_id not found in token");
    }
  }

  void onConnectionStateChange(dynamic currentState, dynamic previousState) {
    print("Connection State Change: $currentState");
  }

  void onError(String message, int? code, dynamic e) {
    print("Pusher Error: $message code: $code exception: $e");
  }

  void onSubscriptionSucceeded(String channelName, dynamic data) {
    print("Subscription Succeeded: $channelName data: $data");
  }

  void onSubscriptionError(String message, dynamic e) {
    print("Subscription Error: $message Exception: $e");
  }

  void onDecryptionFailure(String event, String reason) {
    print("Decryption Failure: $event reason: $reason");
  }

  void onMemberAdded(String channelName, PusherMember member) {
    print("Member Added: $channelName user: $member");
  }

  void onMemberRemoved(String channelName, PusherMember member) {
    print("Member Removed: $channelName user: $member");
  }

  void onSubscriptionCount(String channelName, int subscriptionCount) {
    print("Subscription Count: $channelName count: $subscriptionCount");
  }

  Future<void> fetchMessages() async {
    if (token == null) {
      print("Token is null, cannot fetch messages");
      return;
    }
    try {
      final response = await http.get(
        Uri.parse('${ServerConfiguration.domainNameServer}/api/user/getMessages/$adminId?lastMessageId=$_lastMessageId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newMessages = List<dynamic>.from(data['messages']);
        if (newMessages.isNotEmpty) {
          messages.addAll(newMessages.where((message) {
            return !messages.any((m) => m['id'] == message['id']);
          }).map((message) {
            // Extract and convert each field from message
            int messageId = message['id'];
            int conversationId = message['conversation_id'];
            int senderId = message['sender_id'];
            String senderType = message['sender_type'];
            String senderName = message['sender_name'];
            String userMessage = message['message'];
            String updatedAt = message['updated_at'];
            String createdAt = _convertToSyriaTime(message['created_at']);

            var detailedMessageData = {
              'id': messageId,
              'conversation_id': conversationId,
              'sender_id': senderId,
              'sender_type': senderType,
              'sender_name': senderName,
              'message': userMessage,
              'updated_at': updatedAt,
              'created_at': createdAt,
            };

            return detailedMessageData;
          }).toList());
          _lastMessageId = newMessages.last['id'];
        }
      } else {
        print("Failed to fetch messages: ${response.statusCode}");
        print("Response body: ${response.body}");
      }
    } catch (e) {
      print("Error fetching messages: $e");
    }
  }




  void sendMessage(String message) async {
    if (token == null) {
      print("Token is null, cannot send message");
      return;
    }
    try {
      final response = await http.post(
        Uri.parse('${ServerConfiguration.domainNameServer}/api/user/sendMessages'),
        body: jsonEncode({
          'admin_id': adminId,
          'message': message,
        }),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final newMessage = jsonDecode(response.body);
        if (newMessage['data'] != null) {
          var messageData = newMessage['data'];

          int senderId = messageData['sender_id'];
          String userMessage = messageData['message'];
          String senderType = messageData['sender_type'];
          String senderName = messageData['sender_name'];
          int conversationId = messageData['conversation_id'];
          String updatedAt = messageData['updated_at'];
          String createdAt = _convertToSyriaTime(messageData['created_at']);
          int messageId = messageData['id'];

          var detailedMessageData = {
            'sender_id': senderId,
            'message': userMessage,
            'sender_type': senderType,
            'sender_name': senderName,
            'conversation_id': conversationId,
            'updated_at': updatedAt,
            'created_at': createdAt,
            'id': messageId,
          };

          messages.add(detailedMessageData);
          print("Message sent successfully: $detailedMessageData");
        } else {
          print("Incomplete message data received: $newMessage");
        }
      } else {
        print("Failed to send message: ${response.statusCode}");
        print("Response body: ${response.body}");
      }
    } catch (e) {
      print("Error sending message: $e");
    }
  }

}
