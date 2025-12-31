class ModelPunchin {
  ModelPunchin({
    required this.employeeId,
    required this.date,
    required this.punchIn,
    required this.latitude,
    required this.longitude,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  final int employeeId;
  final DateTime? date;
  final String punchIn;
  final String? latitude;
  final String? longitude;
  final DateTime? updatedAt;
  final DateTime? createdAt;
  final int id;

  ModelPunchin copyWith({
    int? employeeId,
    DateTime? date,
    String? punchIn,
    String? latitude,
    String? longitude,
    DateTime? updatedAt,
    DateTime? createdAt,
    int? id,
  }) {
    return ModelPunchin(
      employeeId: employeeId ?? this.employeeId,
      date: date ?? this.date,
      punchIn: punchIn ?? this.punchIn,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
    );
  }

  factory ModelPunchin.fromJson(Map<String, dynamic> json) {
    return ModelPunchin(
      employeeId: json["employee_id"] ?? 0,
      date: DateTime.tryParse(json["date"] ?? ""),
      punchIn: json["punch_in"] ?? "",
      latitude: json["latitude"] ?? "",
      longitude: json["longitude"] ?? "",
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      id: json["id"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "date":
            "${date?.year.toString().padLeft(4, '0')}-${date?.month.toString().padLeft(2, '0')}-${date?.day.toString().padLeft(2, '0')}",
        "punch_in": punchIn,
        "latitude": latitude,
        "longitude": longitude,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "id": id,
      };

  @override
  String toString() {
    return "$employeeId, $date, $punchIn, $latitude, $longitude, $updatedAt, $createdAt, $id, ";
  }
}
