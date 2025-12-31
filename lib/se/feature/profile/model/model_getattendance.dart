class Modeltodayattendance {
  Modeltodayattendance({
    this.punchIn,
    this.punchOut,
    this.totalActiveHours,
  });

  final String? punchIn;
  final String? punchOut;
  final String? totalActiveHours;

  Modeltodayattendance copyWith({
    String? punchIn,
    String? punchOut,
    String? totalActiveHours,
  }) {
    return Modeltodayattendance(
      punchIn: punchIn ?? this.punchIn,
      punchOut: punchOut ?? this.punchOut,
      totalActiveHours: totalActiveHours ?? this.totalActiveHours,
    );
  }

  factory Modeltodayattendance.fromJson(Map<String, dynamic> json) {
    return Modeltodayattendance(
        punchIn: json["punch_in"] ?? "",
        punchOut: json["punch_out"] ?? "",
        totalActiveHours: json["total_active_hours"] ?? "");
  }

  Map<String, dynamic> toJson() => {
        "punch_in": punchIn,
        "punch_out": punchOut,
        "total_active_hours": totalActiveHours,
      };

  @override
  String toString() {
    return "$punchIn, $punchOut,$totalActiveHours ";
  }
}
