class ModelPunchout {
    ModelPunchout({
        required this.id,
        required this.employeeId,
        required this.date,
        required this.punchIn,
        required this.punchOut,
        required this.latitude,
        required this.longitude,
        required this.createdAt,
        required this.updatedAt,
    });

    final int id;
    final int employeeId;
    final DateTime? date;
    final String punchIn;
    final String punchOut;
    final String latitude;
    final String longitude;
    final DateTime? createdAt;
    final DateTime? updatedAt;

    ModelPunchout copyWith({
        int? id,
        int? employeeId,
        DateTime? date,
        String? punchIn,
        String? punchOut,
        String? latitude,
        String? longitude,
        DateTime? createdAt,
        DateTime? updatedAt,
    }) {
        return ModelPunchout(
            id: id ?? this.id,
            employeeId: employeeId ?? this.employeeId,
            date: date ?? this.date,
            punchIn: punchIn ?? this.punchIn,
            punchOut: punchOut ?? this.punchOut,
            latitude: latitude ?? this.latitude,
            longitude: longitude ?? this.longitude,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
        );
    }

    factory ModelPunchout.fromJson(Map<String, dynamic> json){ 
        return ModelPunchout(
            id: json["id"] ?? 0,
            employeeId: json["employee_id"] ?? 0,
            date: DateTime.tryParse(json["date"] ?? ""),
            punchIn: json["punch_in"] ?? "",
            punchOut: json["punch_out"] ?? "",
            latitude: json["latitude"] ?? "",
            longitude: json["longitude"] ?? "",
            createdAt: DateTime.tryParse(json["created_at"] ?? ""),
            updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "employee_id": employeeId,
        "date": "${date?.year.toString().padLeft(4,'0')}-${date?.month.toString().padLeft(2,'0')}-${date?.day.toString().padLeft(2,'0')}",
        "punch_in": punchIn,
        "punch_out": punchOut,
        "latitude": latitude,
        "longitude": longitude,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };

    @override
    String toString(){
        return "$id, $employeeId, $date, $punchIn, $punchOut, $latitude, $longitude, $createdAt, $updatedAt, ";
    }
}
