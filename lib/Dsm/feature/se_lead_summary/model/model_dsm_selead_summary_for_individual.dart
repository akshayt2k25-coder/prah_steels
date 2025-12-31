class Modeldsmseleadreportforindividual {
  Modeldsmseleadreportforindividual({
    this.employee,
    this.totalLeads,
    this.leads,
  });

  final Employee? employee;
  final TotalLeads? totalLeads;
  final List<Lead>? leads;

  Modeldsmseleadreportforindividual copyWith({
    Employee? employee,
    TotalLeads? totalLeads,
    List<Lead>? leads,
  }) {
    return Modeldsmseleadreportforindividual(
      employee: employee ?? this.employee,
      totalLeads: totalLeads ?? this.totalLeads,
      leads: leads ?? this.leads,
    );
  }

  factory Modeldsmseleadreportforindividual.fromJson(
      Map<String, dynamic> json) {
    return Modeldsmseleadreportforindividual(
      employee:
          json["employee"] == null ? null : Employee.fromJson(json["employee"]),
      totalLeads: json["total_leads"] == null
          ? null
          : TotalLeads.fromJson(json["total_leads"]),
      leads: json["leads"] == null
          ? []
          : List<Lead>.from(json["leads"]!.map((x) => Lead.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "employee": employee?.toJson(),
        "total_leads": totalLeads?.toJson(),
        "leads": leads?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$employee, $totalLeads, $leads, ";
  }
}

class Employee {
  Employee({
    this.employeeId,
    this.employeeName,
    this.employeeCode,
    this.email,
    this.phone,
  });

  final int? employeeId;
  final String? employeeName;
  final String? employeeCode;
  final String? email;
  final String? phone;

  Employee copyWith({
    int? employeeId,
    String? employeeName,
    String? employeeCode,
    String? email,
    String? phone,
  }) {
    return Employee(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      employeeId: json["employee_id"],
      employeeName: json["employee_name"],
      employeeCode: json["employee_code"],
      email: json["email"],
      phone: json["phone"],
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_name": employeeName,
        "employee_code": employeeCode,
        "email": email,
        "phone": phone,
      };

  @override
  String toString() {
    return "$employeeId, $employeeName, $employeeCode, $email, $phone, ";
  }
}

class Lead {
  Lead({
    required this.customerName,
    required this.customerType,
    required this.createdAt,
    required this.location,
    required this.status,
    this.id,
  });

  final String? customerName;
  final String? customerType;
  final String? createdAt;
  final String? location;
  final String? status;
  final int? id;

  Lead copyWith(
      {String? customerName,
      String? customerType,
      String? createdAt,
      String? location,
      String? status,
      int? id}) {
    return Lead(
        customerName: customerName ?? this.customerName,
        customerType: customerType ?? this.customerType,
        createdAt: createdAt ?? this.createdAt,
        location: location ?? this.location,
        status: status ?? this.status,
        id: id ?? this.id);
  }

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      customerName: json["customer_name"],
      customerType: json["customer_type"],
      createdAt: json["created_at"],
      location: json["location"],
      status: json["status"],
      id: json["id"],
    );
  }

  Map<String, dynamic> toJson() => {
        "customer_name": customerName,
        "customer_type": customerType,
        "created_at": createdAt,
        "location": location,
        "status": status,
        "id": id
      };

  @override
  String toString() {
    return "$customerName, $customerType, $createdAt, $location, $status, ";
  }
}

class TotalLeads {
  TotalLeads({
    required this.opened,
    required this.won,
    required this.lost,
  });

  final int? opened;
  final int? won;
  final int? lost;

  TotalLeads copyWith({
    int? opened,
    int? won,
    int? lost,
  }) {
    return TotalLeads(
      opened: opened ?? this.opened,
      won: won ?? this.won,
      lost: lost ?? this.lost,
    );
  }

  factory TotalLeads.fromJson(Map<String, dynamic> json) {
    return TotalLeads(
      opened: json["opened"],
      won: json["won"],
      lost: json["lost"],
    );
  }

  Map<String, dynamic> toJson() => {
        "opened": opened,
        "won": won,
        "lost": lost,
      };

  @override
  String toString() {
    return "$opened, $won, $lost, ";
  }
}
