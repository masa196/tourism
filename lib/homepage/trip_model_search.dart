import 'dart:convert';

List<TripsS> tripsFromJson(String str) {
  final jsonData = json.decode(str);
  if (jsonData is Map<String, dynamic> && jsonData.containsKey('message')) {
    return List<TripsS>.from(jsonData['message'].map((x) => TripsS.fromJson(x)));
  } else {
    throw Exception('Invalid JSON structure');
  }
}

String tripsToJson(List<TripsS> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TripsS {
  int id;
  String flightName;
  String location;
  String image;
  DateTime tripStartDate;
  DateTime tripEndDate;
  int tripCapacity;
  int seatsAvailable;
  int priceNonOptionalActivities;
  int adminId;
  DateTime createdAt;
  DateTime updatedAt;

  TripsS({
    required this.id,
    required this.flightName,
    required this.image,
    required this.location,
    required this.tripStartDate,
    required this.tripEndDate,
    required this.tripCapacity,
    required this.seatsAvailable,
    required this.priceNonOptionalActivities,
    required this.adminId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TripsS.fromJson(Map<String, dynamic> json) => TripsS(
    id: json["id"],
    flightName: json["flight_name"],
    image: json["image"],
    location: json["location"],
    tripStartDate: DateTime.parse(json["trip_start_date"]),
    tripEndDate: DateTime.parse(json["trip_end_date"]),
    tripCapacity: json["trip_capacity"],
    seatsAvailable: json["seats_available"],
    priceNonOptionalActivities: json["price_non_optional_activities"],
    adminId: json["admin_id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "flight_name": flightName,
    "image" : image,
    "location": location,
    "trip_start_date": tripStartDate.toIso8601String(),
    "trip_end_date": tripEndDate.toIso8601String(),
    "trip_capacity": tripCapacity,
    "seats_available": seatsAvailable,
    "price_non_optional_activities": priceNonOptionalActivities,
    "admin_id": adminId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

