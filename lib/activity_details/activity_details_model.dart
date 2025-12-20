import 'dart:convert';
import 'package:intl/intl.dart';
class ActivityDetailsModel {
  int price;
  String photo;
  var latitude;
  var longitude;
  DateTime activityStartTime;
  DateTime activityEndTime;
  String location;
  String description;
  DateTime createdAt;
  DateTime updatedAt;

  ActivityDetailsModel({
    required this.price,
    required this.photo,
    required this.latitude,
    required this.longitude,
    required this.activityStartTime,
    required this.activityEndTime,
    required this.location,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ActivityDetailsModel.fromJson(Map<String, dynamic> json) =>
      ActivityDetailsModel(
        price: json['price'],
        photo: json['photo'],
        latitude: json['latitude'],
        longitude: json['longitude'],
        activityStartTime: DateTime.parse(json['activity_start_time']),
        activityEndTime: DateTime.parse(json['activity_end_time']),
        location: json['location'],
        description: json['description'],
        createdAt: DateTime.parse(json['created_at']),
        updatedAt: DateTime.parse(json['updated_at']),
      );

  Map<String, dynamic> toJson() => {
    'price': price,
    'photo': photo,
    "latitude": latitude,
    "longitude": longitude,
    'activity_start_time': DateFormat('yyyy-MM-dd HH:mm').format(activityStartTime),
    'activity_end_time': DateFormat('yyyy-MM-dd HH:mm').format(activityEndTime),
    'location': location,
    'description': description,
    'created_at': DateFormat('yyyy-MM-dd HH:mm').format(createdAt),
    'updated_at': DateFormat('yyyy-MM-dd HH:mm').format(updatedAt),
  };
}


ActivityDetailsModel activityDetailsFromJson(String str) {
  final jsonData = json.decode(str);
  return ActivityDetailsModel.fromJson(jsonData);
}

String activityDetailsToJson(ActivityDetailsModel data) =>
    json.encode(data.toJson());
