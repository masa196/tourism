class GetTrip {
  final int id;
  final String name;
  final String description;
  final int flightDuration;
  final String flightDate;

  GetTrip({
    required this.id,
    required this.name,
    required this.description,
    required this.flightDuration,
    required this.flightDate,
  });

  factory GetTrip.fromJson(Map<String, dynamic> json) {
    return GetTrip(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      flightDuration: json['flight_duration'],
      flightDate: json['flight_date'],
    );
  }
}
