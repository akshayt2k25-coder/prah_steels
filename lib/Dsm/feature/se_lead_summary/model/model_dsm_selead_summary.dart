class Modeldsmseleadreport {
  Modeldsmseleadreport({
    this.totalLeadsForPeriod,
    this.leadReport,
  });

  final TotalLeads? totalLeadsForPeriod;
  final List<LeadReport>? leadReport;

  Modeldsmseleadreport copyWith({
    TotalLeads? totalLeadsForPeriod,
    List<LeadReport>? leadReport,
  }) {
    return Modeldsmseleadreport(
      totalLeadsForPeriod: totalLeadsForPeriod ?? this.totalLeadsForPeriod,
      leadReport: leadReport ?? this.leadReport,
    );
  }

  factory Modeldsmseleadreport.fromJson(Map<String, dynamic> json) {
    return Modeldsmseleadreport(
      totalLeadsForPeriod: json["total_leads_for_period"] == null
          ? null
          : TotalLeads.fromJson(json["total_leads_for_period"]),
      leadReport: json["lead_report"] == null
          ? []
          : List<LeadReport>.from(
              json["lead_report"]!.map((x) => LeadReport.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "total_leads_for_period": totalLeadsForPeriod?.toJson(),
        "lead_report": leadReport?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$totalLeadsForPeriod, $leadReport, ";
  }
}

class LeadReport {
  LeadReport({
    this.employeeId,
    this.employeeName,
    this.employeeCode,
    this.employeeTypeId,
    this.employeeType,
    this.totalLeads,
  });

  final int? employeeId;
  final String? employeeName;
  final String? employeeCode;
  final int? employeeTypeId;
  final String? employeeType;
  final int? totalLeads;

  LeadReport copyWith({
    int? employeeId,
    String? employeeName,
    String? employeeCode,
    int? employeeTypeId,
    String? employeeType,
    int? totalLeads,
  }) {
    return LeadReport(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
      employeeTypeId: employeeTypeId ?? this.employeeTypeId,
      employeeType: employeeType ?? this.employeeType,
      totalLeads: totalLeads ?? this.totalLeads,
    );
  }

  factory LeadReport.fromJson(Map<String, dynamic> json) {
    return LeadReport(
      employeeId: json["employee_id"],
      employeeName: json["employee_name"],
      employeeCode: json["employee_code"],
      employeeTypeId: json["employee_type_id"],
      employeeType: json["employee_type"],
      totalLeads: json["total_leads"],
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_name": employeeName,
        "employee_code": employeeCode,
        "employee_type_id": employeeTypeId,
        "employee_type": employeeType,
        "total_leads": totalLeads,
      };

  @override
  String toString() {
    return "$employeeId, $employeeName, $employeeCode, $employeeTypeId, $employeeType,  $totalLeads, ";
  }
}

class TotalLeads {
  TotalLeads({
    this.opened,
    this.won,
    this.lost,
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
