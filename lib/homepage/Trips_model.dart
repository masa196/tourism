import 'dart:convert';

List<Trips> tripsFromJson(String str) =>
    List<Trips>.from(json.decode(str).map((x) => Trips.fromJson(x)));

String tripsToJson(List<Trips> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Trips {
  int id;
  String flightName;
  String image;
  String location;
  DateTime tripStartDate;
  DateTime tripEndDate;
  int tripCapacity;
  int seatsAvailable;
  int priceNonOptionalActivities;
  int adminId;
  DateTime createdAt;
  DateTime updatedAt;
  bool isFavorite;


  Trips({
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
    required this.isFavorite,

  });

  factory Trips.fromJson(Map<String, dynamic> json) => Trips(
    id: json["id"],
    flightName: json["flight_name"],
    image: json["image"] ?? "no_image_available", // معالجة الصورة هنا
    location: json["location"],
    tripStartDate: DateTime.parse(json["trip_start_date"]),
    tripEndDate: DateTime.parse(json["trip_end_date"]),
    tripCapacity: json["trip_capacity"],
    seatsAvailable: json["seats_available"],
    priceNonOptionalActivities: json["price_non_optional_activities"],
    adminId: json["admin_id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    isFavorite: json["is_favorite"],

  );


  Map<String, dynamic> toJson() => {
    "id": id,
    "flight_name": flightName,
    "location": location,
    "image": image,
    "trip_start_date": tripStartDate.toIso8601String(),
    "trip_end_date": tripEndDate.toIso8601String(),
    "trip_capacity": tripCapacity,
    "seats_available": seatsAvailable,
    "price_non_optional_activities": priceNonOptionalActivities,
    "admin_id": adminId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "is_favorite": isFavorite,

  };
}
