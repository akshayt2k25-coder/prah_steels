class ModelExcelexportTargetInfluencervisit {
  ModelExcelexportTargetInfluencervisit({
    this.sNo = 0,
    this.employeeName = '',
    this.routeName = '',
    this.assignedDate,
    this.completedVisitsCount = 0,
    this.completedCustomerNames = '',
    this.target = 0,
    this.achieved = 0,
  });

  final int sNo;
  final String employeeName;
  final String routeName;
  final DateTime? assignedDate;
  final int completedVisitsCount;
  final String completedCustomerNames;
  final num target;
  final num achieved;

  ModelExcelexportTargetInfluencervisit copyWith({
    int? sNo,
    String? employeeName,
    String? routeName,
    DateTime? assignedDate,
    int? completedVisitsCount,
    String? completedCustomerNames,
    num? target,
    num? achieved,
  }) {
    return ModelExcelexportTargetInfluencervisit(
      sNo: sNo ?? this.sNo,
      employeeName: employeeName ?? this.employeeName,
      routeName: routeName ?? this.routeName,
      assignedDate: assignedDate ?? this.assignedDate,
      completedVisitsCount: completedVisitsCount ?? this.completedVisitsCount,
      completedCustomerNames:
          completedCustomerNames ?? this.completedCustomerNames,
      target: target ?? this.target,
      achieved: achieved ?? this.achieved,
    );
  }

  factory ModelExcelexportTargetInfluencervisit.fromJson(
      Map<String, dynamic> json) {
    return ModelExcelexportTargetInfluencervisit(
      sNo: json["S.No"] ?? 0,
      employeeName: json["Employee Name"] ?? "",
      routeName: json["Route Name"] ?? "",
      assignedDate: DateTime.tryParse(json["Assigned Date"] ?? ""),
      completedVisitsCount: json["Completed Visits Count"] ?? 0,
      completedCustomerNames: json["Completed Customer Names"] ?? "",
      target: json["Target"] ?? 0,
      achieved: json["Achieved"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "S.No": sNo,
        "Employee Name": employeeName,
        "Route Name": routeName,
        "Assigned Date": assignedDate != null
            ? "${assignedDate!.year.toString().padLeft(4, '0')}-${assignedDate!.month.toString().padLeft(2, '0')}-${assignedDate!.day.toString().padLeft(2, '0')}"
            : null,
        "Completed Visits Count": completedVisitsCount,
        "Completed Customer Names": completedCustomerNames,
        "Target": target,
        "Achieved": achieved,
      };

  @override
  String toString() {
    return "$sNo, $employeeName, $routeName, $assignedDate, $completedVisitsCount, $completedCustomerNames, $target, $achieved";
  }
}
