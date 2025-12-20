import 'dart:convert';

class FavoriteItem {
  final int id;
  final String name;
  final String location;
  final String? type;
  final int? roomCount;
  final String? description;
  final int? rate;
  final int? tripCapacity;
  final int? seatsAvailable;
  final int? priceNonOptionalActivities;
  final String? flightName;
  final String image;
  final String createdAt;
  final String updatedAt;

  FavoriteItem({
    required this.id,
    required this.name,
    required this.location,
    this.type,
    this.roomCount,
    this.description,
    this.rate,
    this.tripCapacity,
    this.seatsAvailable,
    this.priceNonOptionalActivities,
    this.flightName,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FavoriteItem.fromJson(Map<String, dynamic> json) {
    return FavoriteItem(
      id: json['id'],
      name: json['flight_name'] ?? json['name'],
      location: json['location'],
      type: json['type'],
      roomCount: json['room_count'],
      description: json['description'],
      rate: json['rate'],
      tripCapacity: json['trip_capacity'],
      seatsAvailable: json['seats_available'],
      priceNonOptionalActivities: json['price_non_optional_activities'],
      flightName: json['flight_name'],
      image: json['image'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}


/*
class Favorite {
  final int id;
  final String name;
  final String location;
  final String type;
  final String image;

  Favorite({
    required this.id,
    required this.name,
    required this.location,
    required this.type,
    required this.image,
  });

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
      id: json['id'],
      name: json.containsKey('flight_name') ? json['flight_name'] : json['name'],
      location: json['location'],
      type: json.containsKey('trip_start_date') ? 'رحلة' : json.containsKey('room_count') ? 'فندق' : 'مطعم',
      image: json['image'],
    );
  }
}
*/