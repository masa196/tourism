import 'dart:convert';

import 'package:intl/intl.dart';

class AllActivity {
  int id;
  String name;
  String location;
  int price;
  String photo ;
  DateTime activityStartTime;
  DateTime activityEndTime;
  String description;


  AllActivity({
    required this.id,
    required this.name,
    required this.location,
    required this.price,
    required this.photo,
    required this.description,
    required this.activityEndTime,
    required this.activityStartTime,
  });
  factory AllActivity.fromJson(Map<String, dynamic> json) => AllActivity(
      id: json["id"],
      name: json["name"],
      location: json["location"],
      price: json["price"],
      photo: json['photo'] ?? "no_image_available",
      description: json["description"],
      activityStartTime: DateTime.parse(json["activity_start_time"]),
      activityEndTime: DateTime.parse(json["activity_end_time"]),
  );

  Map<String, dynamic> toJson() =>
      {"id": id,
        "name": name,
        "location": location,
        "price": price,
        'description': description,
        'photo': photo,
        'activity_start_time': DateFormat('yyyy-MM-dd HH:mm').format(activityStartTime),
        'activity_end_time': DateFormat('yyyy-MM-dd HH:mm').format(activityEndTime)};
}

List<AllActivity> allActivityFromJson(String str) => List<AllActivity>.from(
    json.decode(str).map((x) => AllActivity.fromJson(x)));

String allActivityToJson(List<AllActivity> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
