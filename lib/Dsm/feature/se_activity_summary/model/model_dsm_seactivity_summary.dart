class Modeldsmseactivityreport {
  Modeldsmseactivityreport({
    this.totalActivitiesForPeriod,
    this.activityReport,
  });

  final int? totalActivitiesForPeriod;
  final List<ActivityReport>? activityReport;

  Modeldsmseactivityreport copyWith({
    int? totalActivitiesForPeriod,
    List<ActivityReport>? activityReport,
  }) {
    return Modeldsmseactivityreport(
      totalActivitiesForPeriod:
          totalActivitiesForPeriod ?? this.totalActivitiesForPeriod,
      activityReport: activityReport ?? this.activityReport,
    );
  }

  factory Modeldsmseactivityreport.fromJson(Map<String, dynamic> json) {
    return Modeldsmseactivityreport(
      totalActivitiesForPeriod: json["total_activities_for_period"],
      activityReport: json["activity_report"] == null
          ? null
          : List<ActivityReport>.from(
              json["activity_report"]!.map((x) => ActivityReport.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "total_activities_for_period": totalActivitiesForPeriod,
        "activity_report": activityReport?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$totalActivitiesForPeriod, $activityReport, ";
  }
}

class ActivityReport {
  ActivityReport({
    this.employeeId,
    this.employeeName,
    this.employeeCode,
    this.totalActivities,
  });

  final int? employeeId;
  final String? employeeName;
  final String? employeeCode;
  final int? totalActivities;

  ActivityReport copyWith({
    int? employeeId,
    String? employeeName,
    String? employeeCode,
    int? totalActivities,
  }) {
    return ActivityReport(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
      totalActivities: totalActivities ?? this.totalActivities,
    );
  }

  factory ActivityReport.fromJson(Map<String, dynamic> json) {
    return ActivityReport(
      employeeId: json["employee_id"],
      employeeName: json["employee_name"],
      employeeCode: json["employee_code"],
      totalActivities: json["total_activities"],
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_name": employeeName,
        "employee_code": employeeCode,
        "total_activities": totalActivities,
      };

  @override
  String toString() {
    return "$employeeId, $employeeName, $employeeCode, $totalActivities, ";
  }
}
