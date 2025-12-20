import 'dart:convert';
class Trip {
  String flight_name;
  String location;

  Trip({
    required this.flight_name,
    required this.location,
  });

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
        flight_name: json["flight_name"],
        location: json["location"],
      );

  Map<String, dynamic> toJson() => {
        "flight_name": flight_name,
        "location": location,
      };
}

class AllRserves {
  int id;
  String payment_status;
  String reservation_status;
  String booking_price;
  Trip trip;

  AllRserves({
    required this.id,
    required this.payment_status,
    required this.reservation_status,
    required this.booking_price,
    required this.trip,
  });

  factory AllRserves.fromJson(Map<String, dynamic> json) => AllRserves(
        id: json["id"],
        payment_status: json["payment_status"],
        reservation_status: json["reservation_status"],
        booking_price: json["booking_price"],
        trip: Trip.fromJson(json["trip"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "payment_status": payment_status,
        "reservation_status": reservation_status,
        "booking_price": booking_price,
        "trip": trip.toJson(),
      };
}

List<AllRserves> allreservesFromJson(String str) =>
    List<AllRserves>.from(json.decode(str).map((x) => AllRserves.fromJson(x)));

String allreservesToJson(List<AllRserves> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
