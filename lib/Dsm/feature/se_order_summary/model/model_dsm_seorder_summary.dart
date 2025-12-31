class Modeldsmseorderreport {
  Modeldsmseorderreport({
    this.totalOrdersForPeriod,
    this.orderReport,
  });

  final int? totalOrdersForPeriod;
  final List<OrderReport>? orderReport;

  Modeldsmseorderreport copyWith({
    int? totalOrdersForPeriod,
    List<OrderReport>? orderReport,
  }) {
    return Modeldsmseorderreport(
      totalOrdersForPeriod: totalOrdersForPeriod ?? this.totalOrdersForPeriod,
      orderReport: orderReport ?? this.orderReport,
    );
  }

  factory Modeldsmseorderreport.fromJson(Map<String, dynamic> json) {
    return Modeldsmseorderreport(
      totalOrdersForPeriod: json["total_orders_for_period"] ?? 0,
      orderReport: json["order_report"] == null
          ? []
          : List<OrderReport>.from(
              json["order_report"].map((x) => OrderReport.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "total_orders_for_period": totalOrdersForPeriod,
        "order_report": orderReport?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    if (orderReport == null || orderReport!.isEmpty) {
      return "No Data";
    }
    return "Total Orders for Period: ${totalOrdersForPeriod ?? 0}, Reports: $orderReport";
  }
}

class OrderReport {
  OrderReport({
    this.employeeId,
    this.employeeName,
    this.employeeCode,
    this.employeeTypeId,
    this.employeeType,
    this.totalOrders,
  });

  final int? employeeId;
  final String? employeeName;
  final String? employeeCode;
  final int? employeeTypeId;
  final String? employeeType;
  final int? totalOrders;

  OrderReport copyWith({
    int? employeeId,
    String? employeeName,
    String? employeeCode,
    int? employeeTypeId,
    String? employeeType,
    int? totalOrders,
  }) {
    return OrderReport(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
      employeeTypeId: employeeTypeId ?? this.employeeTypeId,
      employeeType: employeeType ?? this.employeeType,
      totalOrders: totalOrders ?? this.totalOrders,
    );
  }

  factory OrderReport.fromJson(Map<String, dynamic> json) {
    return OrderReport(
      employeeId: json["employee_id"] ?? 0,
      employeeName: json["employee_name"] ?? "No Data",
      employeeCode: json["employee_code"] ?? "No Data",
      employeeTypeId: json["employee_type_id"] ?? 0,
      employeeType: json["employee_type"] ?? "No Data",
      totalOrders: json["total_orders"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_name": employeeName,
        "employee_code": employeeCode,
        "employee_type_id": employeeTypeId,
        "employee_type": employeeType,
        "total_orders": totalOrders,
      };

  @override
  String toString() {
    return "Employee: ${employeeName ?? "No Data"} "
        "(Code: ${employeeCode ?? "No Data"}), "
        "Type: ${employeeType ?? "No Data"}, "
        "Total Orders: ${totalOrders ?? 0}";
  }
}
