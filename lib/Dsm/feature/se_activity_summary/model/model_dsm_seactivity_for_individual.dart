class Modeldsmseactivityreportforindividual {
  Modeldsmseactivityreportforindividual({
    this.employeeDetails,
    this.activities,
  });

  final EmployeeDetails? employeeDetails;
  final List<Activity>? activities;

  Modeldsmseactivityreportforindividual copyWith({
    EmployeeDetails? employeeDetails,
    List<Activity>? activities,
  }) {
    return Modeldsmseactivityreportforindividual(
      employeeDetails: employeeDetails ?? this.employeeDetails,
      activities: activities ?? this.activities,
    );
  }

  factory Modeldsmseactivityreportforindividual.fromJson(
      Map<String, dynamic> json) {
    return Modeldsmseactivityreportforindividual(
      employeeDetails: json["employee_details"] == null
          ? null
          : EmployeeDetails.fromJson(json["employee_details"]),
      activities: json["activities"] == null
          ? []
          : List<Activity>.from(
              json["activities"]!.map((x) => Activity.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_details": employeeDetails?.toJson(),
        "activities": activities?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$employeeDetails, $activities, ";
  }
}

class Activity {
  Activity({
    this.activityId,
    this.activityType,
    this.dealerCode,
    this.dealerName,
    this.completedDate,
    this.assignedDate,
    this.status,
  });

  final int? activityId;
  final String? activityType;
  final String? dealerCode;
  final String? dealerName;
  final String? completedDate;
  final dynamic assignedDate;
  final String? status;

  Activity copyWith({
    int? activityId,
    String? activityType,
    String? dealerCode,
    String? dealerName,
    String? completedDate,
    dynamic assignedDate,
    String? status,
  }) {
    return Activity(
      activityId: activityId ?? this.activityId,
      activityType: activityType ?? this.activityType,
      dealerCode: dealerCode ?? this.dealerCode,
      dealerName: dealerName ?? this.dealerName,
      completedDate: completedDate ?? this.completedDate,
      assignedDate: assignedDate ?? this.assignedDate,
      status: status ?? this.status,
    );
  }

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      activityId: json["activity_id"],
      activityType: json["activity_type"],
      dealerCode: json["dealer_code"],
      dealerName: json["dealer_name"],
      completedDate: json["completed_date"],
      assignedDate: json["assigned_date"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "activity_id": activityId,
        "activity_type": activityType,
        "dealer_code": dealerCode,
        "dealer_name": dealerName,
        "completed_date": completedDate,
        "assigned_date": assignedDate,
        "status": status,
      };

  @override
  String toString() {
    return "$activityId, $activityType, $dealerCode, $dealerName, $completedDate, $assignedDate, $status, ";
  }
}

class EmployeeDetails {
  EmployeeDetails({
    this.employeeId,
    this.employeeName,
    this.employeeCode,
    this.email,
    this.phone,
    this.totalActivities,
  });

  final int? employeeId;
  final String? employeeName;
  final String? employeeCode;
  final String? email;
  final String? phone;
  final int? totalActivities;

  EmployeeDetails copyWith({
    int? employeeId,
    String? employeeName,
    String? employeeCode,
    String? email,
    String? phone,
    int? totalActivities,
  }) {
    return EmployeeDetails(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      totalActivities: totalActivities ?? this.totalActivities,
    );
  }

  factory EmployeeDetails.fromJson(Map<String, dynamic> json) {
    return EmployeeDetails(
      employeeId: json["employee_id"],
      employeeName: json["employee_name"],
      employeeCode: json["employee_code"],
      email: json["email"],
      phone: json["phone"],
      totalActivities: json["total_activities"],
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_name": employeeName,
        "employee_code": employeeCode,
        "email": email,
        "phone": phone,
        "total_activities": totalActivities,
      };

  @override
  String toString() {
    return "$employeeId, $employeeName, $employeeCode, $email, $phone, $totalActivities, ";
  }
}
