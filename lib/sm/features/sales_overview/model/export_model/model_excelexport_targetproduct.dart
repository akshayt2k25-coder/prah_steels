class ModelExcelexportTargetProducts {
  ModelExcelexportTargetProducts({
    this.sNo = 0,
    this.employeeName = "",
    this.employeeEmail = "",
    this.targetTiscon = 0,
    this.achievedDeliveredQuantity = 0,
  });

  final int sNo;
  final String employeeName;
  final String employeeEmail;
  final int targetTiscon;
  final int achievedDeliveredQuantity;

  ModelExcelexportTargetProducts copyWith({
    int? sNo,
    String? employeeName,
    String? employeeEmail,
    int? targetTiscon,
    int? achievedDeliveredQuantity,
  }) {
    return ModelExcelexportTargetProducts(
      sNo: sNo ?? this.sNo,
      employeeName: employeeName ?? this.employeeName,
      employeeEmail: employeeEmail ?? this.employeeEmail,
      targetTiscon: targetTiscon ?? this.targetTiscon,
      achievedDeliveredQuantity:
          achievedDeliveredQuantity ?? this.achievedDeliveredQuantity,
    );
  }

  factory ModelExcelexportTargetProducts.fromJson(Map<String, dynamic> json) {
    return ModelExcelexportTargetProducts(
      sNo: json["S.No"] ?? 0,
      employeeName: json["Employee Name"] ?? "",
      employeeEmail: json["Employee Email"] ?? "",
      targetTiscon: json["Target (Tiscon)"] ?? 0,
      achievedDeliveredQuantity: json["Achieved (Delivered Quantity)"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "S.No": sNo,
        "Employee Name": employeeName,
        "Employee Email": employeeEmail,
        "Target (Tiscon)": targetTiscon,
        "Achieved (Delivered Quantity)": achievedDeliveredQuantity,
      };

  @override
  String toString() {
    return "$sNo, $employeeName, $employeeEmail, $targetTiscon, $achievedDeliveredQuantity";
  }
}
