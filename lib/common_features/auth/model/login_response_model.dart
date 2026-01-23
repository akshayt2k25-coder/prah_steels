class EmployeeResponse {
  final Employee? employee;
  final String? token;
  final String? status;
  final String? role;
  final DealerLoginModel? dealer;

  EmployeeResponse({
    this.employee,
    this.dealer,
    this.token,
    this.status,
    this.role,
  });

  factory EmployeeResponse.fromJson(Map<String, dynamic> json) {
    return EmployeeResponse(
      employee:
          json['employee'] != null ? Employee.fromJson(json['employee']) : null,
      token: json['token'],
      role: json['role'],
      status: json['status'],
      dealer: json['dealer'] != null
          ? DealerLoginModel.fromJson(json['dealer'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employee': employee?.toJson(),
      'token': token,
      'status': status,
      "dealer": dealer
    };
  }

  EmployeeResponse copyWith({
    Employee? employee,
    String? token,
    String? status,
    DealerLoginModel? dealer,
  }) {
    return EmployeeResponse(
      employee: employee ?? this.employee,
      token: token ?? this.token,
      status: status ?? this.status,
      dealer: dealer ?? this.dealer,
    );
  }
}

class Employee {
  final int? id;
  final String? employeeCode;
  final String? name;
  final String? designation;
  final String? email;
  final String? phone;
  final bool? passwordResetFlag;
  final String? address;
  final String? photo;
  final String? emergencyContact;

  Employee({
    this.id,
    this.employeeCode,
    this.name,
    this.designation,
    this.email,
    this.phone,
    this.passwordResetFlag,
    this.address,
    this.photo,
    this.emergencyContact,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      employeeCode: json['employee_code'],
      name: json['name'],
      designation: json['designation'],
      email: json['email'],
      phone: json['phone'],
      passwordResetFlag: json['password_reset_flag'],
      // employeeType: json['employee_type'],
      address: json['address'],
      photo: json['photo'],
      emergencyContact: json['emergency_contact'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employee_code': employeeCode,
      'name': name,
      'designation': designation,
      'email': email,
      'phone': phone,
      'password_reset_flag': passwordResetFlag,
      // 'employee_type': employeeType,
      'address': address,
      'photo': photo,
      'emergency_contact': emergencyContact,
    };
  }

  Employee copyWith({
    int? id,
    String? employeeCode,
    String? name,
    String? designation,
    String? email,
    String? phone,
    String? employeeType,
    String? address,
    String? photo,
    bool? passwordResetFlag,
    String? emergencyContact,
  }) {
    return Employee(
      id: id ?? this.id,
      employeeCode: employeeCode ?? this.employeeCode,
      name: name ?? this.name,
      designation: designation ?? this.designation,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      passwordResetFlag: passwordResetFlag ?? this.passwordResetFlag,
      // employeeType: employeeType ?? this.employeeType,
      address: address ?? this.address,
      photo: photo ?? this.photo,
      emergencyContact: emergencyContact ?? this.emergencyContact,
    );
  }
}

class DealerLoginModel {
  final int? id;
  final String? dealerCode;
  final String? name;
  final String? email;
  final bool? passwordResetFlag;
  final String? phone;
  final String? address;

  DealerLoginModel({
    this.id,
    this.dealerCode,
    this.name,
    this.email,
    this.passwordResetFlag,
    this.phone,
    this.address,
  });

  factory DealerLoginModel.fromJson(Map<String, dynamic> json) {
    return DealerLoginModel(
      id: json['id'],
      dealerCode: json['dealer_code'],
      name: json['name'],
      email: json['email'],
      passwordResetFlag: json['password_reset_flag'],
      phone: json['phone'],
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'dealer_code': dealerCode,
        'name': name,
        'email': email,
        'password_reset_flag': passwordResetFlag,
        'phone': phone,
        'address': address,
      };

  DealerLoginModel copyWith({
    int? id,
    String? dealerCode,
    String? name,
    String? email,
    bool? passwordResetFlag,
    String? phone,
    String? address,
  }) {
    return DealerLoginModel(
      id: id ?? this.id,
      dealerCode: dealerCode ?? this.dealerCode,
      name: name ?? this.name,
      email: email ?? this.email,
      passwordResetFlag: passwordResetFlag ?? this.passwordResetFlag,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }
}

class User {
  final int? id;
  final String? employeeCode;
  final String? name;
  final String? designation;
  final String? email;
  final String? phone;
  final int? employeeTypeId;
  final String? password;
  final String? address;
  final String? photo;
  final String? emergencyContact;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final EmployeeType? employeeType;
  final String? area;
  final ReportingManager? reportingManager;
  final String? reportingManagername;

  User(
      {this.id,
      this.employeeCode,
      this.name,
      this.designation,
      this.email,
      this.phone,
      this.employeeTypeId,
      this.password,
      this.address,
      this.photo,
      this.emergencyContact,
      this.createdAt,
      this.updatedAt,
      this.employeeType,
      this.area,
      this.reportingManager,
      this.reportingManagername});

  // Factory constructor for JSON deserialization
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      employeeCode: json['employee_code'],
      name: json['name'],
      designation: json['designation'],
      email: json['email'],
      phone: json['phone'],
      employeeTypeId: json['employee_type_id'],
      password: json['password'],
      address: json['address'],
      photo: json['photo'],
      emergencyContact: json['emergency_contact'],
      area: json['area'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      // employeeType: json['employee_type'] != null
      //     ? EmployeeType.fromJson(json['employee_type'])
      //     : null,
      reportingManager: json['reporting_manager'] != null
          ? ReportingManager.fromJson(json['reporting_manager'])
          : null,
      reportingManagername: json['reporting_manager_name'],
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employee_code': employeeCode,
      'name': name,
      'designation': designation,
      'email': email,
      'phone': phone,
      'employee_type_id': employeeTypeId,
      'password': password,
      'address': address,
      'photo': photo,
      'emergency_contact': emergencyContact,
      'area': area,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'employee_type': employeeType?.toJson(),
      'reporting_manager': reportingManager?.toJson(),
      'reporting_manager_name': reportingManagername,
    };
  }

  // copyWith method
  User copyWith({
    int? id,
    String? employeeCode,
    String? name,
    String? designation,
    String? email,
    String? phone,
    int? employeeTypeId,
    String? password,
    String? address,
    String? photo,
    String? emergencyContact,
    DateTime? createdAt,
    DateTime? updatedAt,
    EmployeeType? employeeType,
    String? area,
  }) {
    return User(
      id: id ?? this.id,
      employeeCode: employeeCode ?? this.employeeCode,
      name: name ?? this.name,
      designation: designation ?? this.designation,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      employeeTypeId: employeeTypeId ?? this.employeeTypeId,
      password: password ?? this.password,
      address: address ?? this.address,
      photo: photo ?? this.photo,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      employeeType: employeeType ?? this.employeeType,
      area: area ?? this.area,
    );
  }
}

class EmployeeType {
  final int? id;
  final String? typeName;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  EmployeeType({
    this.id,
    this.typeName,
    this.createdAt,
    this.updatedAt,
  });

  factory EmployeeType.fromJson(Map<String, dynamic> json) {
    return EmployeeType(
      id: json['id'],
      typeName: json['type_name'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type_name': typeName,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class ReportingManager {
  int? id;
  String? name;

  ReportingManager({this.id, this.name});

  factory ReportingManager.fromJson(Map<String, dynamic> json) {
    return ReportingManager(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}
