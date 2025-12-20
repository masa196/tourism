class ActivityTrip {
  final int id;
  final String name;
  final String description;
  final String actDuration;

  ActivityTrip({
    required this.id,
    required this.name,
    required this.description,
    required this.actDuration,
  });

  factory ActivityTrip.fromJson(Map<String, dynamic> json) {
    return ActivityTrip(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      actDuration: json['act_duration'],
    );
  }
}
