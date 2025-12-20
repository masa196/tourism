import 'dart:convert';

List<Rest> RestFromJson(String str) {
  final jsonData = json.decode(str);
  if (jsonData is Map<String, dynamic> && jsonData['message'] is List) {
    return List<Rest>.from((jsonData['message'] as List).map((x) => Rest.fromJson(x as Map<String, dynamic>)));
  } else {
    throw Exception('Unexpected JSON format');
  }
}

String restToJson(List<Rest> data) {
  final jsonData = data.map((x) => x.toJson()).toList();
  return json.encode(jsonData);
}

class Rest {
  int id;
  String name;
  String location;
  String type;
  int tableCount;
  int rate;
  String image;
  String description;
  int adminId;
  DateTime createdAt;
  DateTime updatedAt;
  bool isFavorite; // إضافة الحقل الجديد

  Rest({
    required this.id,
    required this.name,
    required this.location,
    required this.type,
    required this.rate,
    required this.tableCount,
    required this.image,
    required this.description,
    required this.adminId,
    required this.createdAt,
    required this.updatedAt,
        required this.isFavorite, // تحديث في الإنشاء

  });

  factory Rest.fromJson(Map<String, dynamic> json) => Rest(
    id: json["id"],
    name: json["name"],
    rate: json["rate"],
    location: json["location"],
    type: json["type"],
    tableCount: json["table_count"],
    image: json["image"],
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
    'rate': rate,
    "type": type,
    "table_count": tableCount,
    "image": image,
    "description": description,
    "admin_id": adminId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
            "is_favorite": isFavorite, // تضمين الحقل الجديد

  };
}
