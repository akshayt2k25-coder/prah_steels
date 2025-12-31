class Modelroutereportemplyee {
  Modelroutereportemplyee({
    this.employeeId,
    this.employeeCode,
    this.name,
    this.email,
    this.phone,
    this.designation,
    this.employeeTypeId,
    this.districtId,
    this.districtName,
  });

  final int? employeeId;
  final String? employeeCode;
  final String? name;
  final String? email;
  final String? phone;
  final String? designation;
  final int? employeeTypeId;
  final int? districtId;
  final String? districtName;

  Modelroutereportemplyee copyWith({
    int? employeeId,
    String? employeeCode,
    String? name,
    String? email,
    String? phone,
    String? designation,
    int? employeeTypeId,
    int? districtId,
    String? districtName,
  }) {
    return Modelroutereportemplyee(
      employeeId: employeeId ?? this.employeeId,
      employeeCode: employeeCode ?? this.employeeCode,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      designation: designation ?? this.designation,
      employeeTypeId: employeeTypeId ?? this.employeeTypeId,
      districtId: districtId ?? this.districtId,
      districtName: districtName ?? this.districtName,
    );
  }

  factory Modelroutereportemplyee.fromJson(Map<String, dynamic> json) {
    return Modelroutereportemplyee(
      employeeId: json["employee_id"],
      employeeCode: json["employee_code"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
      designation: json["designation"],
      employeeTypeId: json["employee_type_id"],
      districtId: json["district_id"],
      districtName: json["district_name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_code": employeeCode,
        "name": name,
        "email": email,
        "phone": phone,
        "designation": designation,
        "employee_type_id": employeeTypeId,
        "district_id": districtId,
        "district_name": districtName,
      };

  @override
  String toString() {
    return "$employeeId, $employeeCode, $name, $email, $phone, $designation, $employeeTypeId, $districtId, $districtName, ";
  }
}
