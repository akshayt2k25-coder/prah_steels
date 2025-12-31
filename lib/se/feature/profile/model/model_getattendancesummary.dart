class ModelGetAttendanceSummary {
  ModelGetAttendanceSummary({
    this.date,
    this.punchIn,
    this.punchOut,
    this.totalActiveHours,
    this.status,
    this.leavetype,
    this.startingRemarks,
    this.endingRemarks,
    this.startingKm,
    this.endingKm,
    this.startingAttachment,
    this.endingAttachment,
  });

  final String? date;
  final String? punchIn;
  final String? punchOut;
  final String? totalActiveHours;
  final String? status;
  final String? leavetype;
  final String? startingRemarks;
  final String? endingRemarks;
  final num? startingKm;
  final num? endingKm;
  final String? startingAttachment;
  final String? endingAttachment;

  // Copy with method for easy object cloning with modifications
  ModelGetAttendanceSummary copyWith({
    String? date,
    String? punchIn,
    String? punchOut,
    String? totalActiveHours,
    String? status,
    String? leavetype,
    String? startingRemarks,
    String? endingRemarks,
    num? startingKm,
    num? endingKm,
    String? startingAttachment,
    String? endingAttachment,
  }) {
    return ModelGetAttendanceSummary(
      date: date ?? this.date,
      punchIn: punchIn ?? this.punchIn,
      punchOut: punchOut ?? this.punchOut,
      totalActiveHours: totalActiveHours ?? this.totalActiveHours,
      status: status ?? this.status,
      leavetype: leavetype ?? this.leavetype,
      startingRemarks: startingRemarks ?? this.startingRemarks,
      endingRemarks: endingRemarks ?? this.endingRemarks,
      startingKm: startingKm ?? this.startingKm,
      endingKm: endingKm ?? this.endingKm,
      startingAttachment: startingAttachment ?? this.startingAttachment,
      endingAttachment: endingAttachment ?? this.endingAttachment,
    );
  }

  // Factory constructor to create an instance from JSON map
  factory ModelGetAttendanceSummary.fromJson(Map<String, dynamic> json) {
    return ModelGetAttendanceSummary(
      date: json["date"] ?? "",
      punchIn: json["punch_in"] ?? "----",
      punchOut: json["punch_out"] ?? "----",
      totalActiveHours: json["total_active_hours"] ?? "----",
      status: json["status"] ?? "----",
      leavetype: json["leave_type"] ?? "----",
      startingRemarks:
          (json["starting_remarks"] == null || json["starting_remarks"] == "")
              ? "No Remaks"
              : json["starting_remarks"],
      endingRemarks:
          (json["ending_remarks"] == null || json["ending_remarks"] == "")
              ? "No Remaks"
              : json["ending_remarks"],
      startingKm: json["starting_km"] is num
          ? json["starting_km"]
          : num.tryParse(json["starting_km"]?.toString() ?? '----'),
      endingKm: json["ending_km"] is num
          ? json["ending_km"]
          : num.tryParse(json["ending_km"]?.toString() ?? '----'),
      startingAttachment: json["starting_attachment"] ?? "----",
      endingAttachment: json["ending_attachment"] ?? "----",
    );
  }

  // Convert the instance to JSON map with date formatted as dd/MM/yyyy
  Map<String, dynamic> toJson() => {
        "date": date,
        "punch_in": punchIn,
        "punch_out": punchOut,
        "total_active_hours": totalActiveHours,
        "status": status,
        "leave_type": leavetype,
        "starting_remarks": startingRemarks,
        "ending_remarks": endingRemarks,
        "starting_km": startingKm,
        "ending_km": endingKm,
        "starting_attachment": startingAttachment,
        "ending_attachment": endingAttachment,
      };

  @override
  String toString() {
    return "date: $date, punchIn: $punchIn, punchOut: $punchOut, totalActiveHours: $totalActiveHours, status: $status, leavetype: $leavetype, startingRemarks: $startingRemarks, endingRemarks: $endingRemarks, startingKm: $startingKm, endingKm: $endingKm, startingAttachment: $startingAttachment, endingAttachment: $endingAttachment";
  }
}
