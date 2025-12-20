import 'dart:convert';

List<Hotels> hotelsFromJson(String str) {
  final jsonData = json.decode(str);
  if (jsonData is Map<String, dynamic> && jsonData['hotels'] is List) {
    return List<Hotels>.from(
      (jsonData['hotels'] as List).map((x) => Hotels.fromJson(x as Map<String, dynamic>))
    );
  } else {
    throw Exception('Unexpected JSON format');
  }
}


List<Hotels> hotelsSFromJson(String str) {
  final jsonData = json.decode(str);
  if (jsonData is List) {
    return List<Hotels>.from(jsonData.map((x) => Hotels.fromJson(x as Map<String, dynamic>)));
  } else {
    throw Exception('Unexpected JSON format');
  }
}

String hotelsToJson(List<Hotels> data) {
  final jsonData = data.map((x) => x.toJson()).toList();
  return json.encode(jsonData);
}
class Hotels {
  int id;
  String name;
  String location;
  int roomCount;
  String image;
  int rating;
  String description;
  int adminId;
  DateTime createdAt;
  DateTime updatedAt;
  bool isFavorite; // إضافة الحقل الجديد

  Hotels({
    required this.id,
    required this.name,
    required this.location,
    required this.roomCount,
    required this.image,
    required this.rating,
    required this.description,
    required this.adminId,
    required this.createdAt,
    required this.updatedAt,
    required this.isFavorite, // تحديث في الإنشاء
  });

  factory Hotels.fromJson(Map<String, dynamic> json) => Hotels(
        id: json["id"],
        name: json["name"],
        location: json["location"],
        roomCount: json["room_count"],
        image: json["image"],
        rating: json["rate"],
        description: json["description"],
        adminId: json["admin_id"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        isFavorite: json["is_favorite"], // تضمين الحقل الجديد
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "location": location,
        "room_count": roomCount,
        "image": image,
        "rate": rating,
        "description": description,
        "admin_id": adminId,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "is_favorite": isFavorite, // تضمين الحقل الجديد
      };
}
