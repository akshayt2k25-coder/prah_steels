class ModelAreasalesOfficer {
  ModelAreasalesOfficer({
    this.asoId,
    this.asoName,
    this.email,
    this.phone,
    this.employeeCode,
  });

  int? asoId;
  String? asoName;
  String? email;
  String? phone;
  String? employeeCode;

  ModelAreasalesOfficer copyWith({
    int? asoId,
    String? asoName,
    String? email,
    String? phone,
    String? employeeCode,
  }) {
    return ModelAreasalesOfficer(
      asoId: asoId ?? this.asoId,
      asoName: asoName ?? this.asoName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      employeeCode: employeeCode ?? this.employeeCode,
    );
  }

  factory ModelAreasalesOfficer.fromJson(Map<String, dynamic> json) {
    return ModelAreasalesOfficer(
      asoId: json["aso_id"],
      asoName: _stringOrNil(json["aso_name"]),
      email: _stringOrNil(json["email"]),
      phone: _stringOrNil(json["phone"]),
      employeeCode: _stringOrNil(json["employee_code"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "aso_id": asoId,
        "aso_name": asoName,
        "email": email,
        "phone": phone,
        "employee_code": employeeCode,
      };

  /// Helper to convert null/empty string to 'nil'
  static String _stringOrNil(dynamic value) {
    if (value == null || value.toString().trim().isEmpty) {
      return 'nil';
    }
    return value.toString();
  }
}
