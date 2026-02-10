class Modeldsmsalessummary {
  Modeldsmsalessummary({
    this.totalSalesForPeriod,
    this.totalQtyForPeriod,
    this.salesReport,
  });
  final num? totalSalesForPeriod;
  final num? totalQtyForPeriod;
  final List<SalesReport>? salesReport;

  Modeldsmsalessummary copyWith({
    num? totalSalesForPeriod,
    num? totalQtyForPeriod,
    List<SalesReport>? salesReport,
  }) {
    return Modeldsmsalessummary(
      totalSalesForPeriod: totalSalesForPeriod ?? this.totalSalesForPeriod,
      totalQtyForPeriod: totalQtyForPeriod ?? this.totalQtyForPeriod,
      salesReport: salesReport ?? this.salesReport,
    );
  }

  factory Modeldsmsalessummary.fromJson(Map<String, dynamic> json) {
    return Modeldsmsalessummary(
      totalSalesForPeriod: json["total_sales_for_period"],
      totalQtyForPeriod: json["total_qty_for_period"],
      salesReport: json["sales_report"] == null
          ? []
          : List<SalesReport>.from(
              json["sales_report"]!.map((x) => SalesReport.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "total_sales_for_period": totalSalesForPeriod,
        "total_qty_for_period": totalQtyForPeriod,
        "sales_report": salesReport?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$totalSalesForPeriod, $salesReport, ";
  }
}

class SalesReport {
  SalesReport({
    this.employeeId,
    this.employeeName,
    this.employeeCode,
    this.employeeTypeId,
    this.employeeType,
    this.totalSalesReport,
    this.totalQty,
    this.orders,
  });

  final int? employeeId;
  final String? employeeName;
  final String? employeeCode;
  final int? employeeTypeId;
  final String? employeeType;
  final num? totalSalesReport;
  final num? totalQty;
  final List<Order>? orders;

  SalesReport copyWith({
    int? employeeId,
    String? employeeName,
    String? employeeCode,
    int? employeeTypeId,
    String? employeeType,
    num? totalSalesReport,
    num? totalQty,
    List<Order>? orders,
  }) {
    return SalesReport(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
      employeeTypeId: employeeTypeId ?? this.employeeTypeId,
      employeeType: employeeType ?? this.employeeType,
      totalSalesReport: totalSalesReport ?? this.totalSalesReport,
      totalQty: totalQty ?? this.totalQty,
      orders: orders ?? this.orders,
    );
  }

  factory SalesReport.fromJson(Map<String, dynamic> json) {
    return SalesReport(
      employeeId: json["employee_id"],
      employeeName: json["employee_name"],
      employeeCode: json["employee_code"],
      employeeTypeId: json["employee_type_id"],
      employeeType: json["employee_type"],
      totalSalesReport: json["total_sales_report"],
      totalQty: json["total_qty_report"],
      orders: json["orders"] == null
          ? []
          : List<Order>.from(json["orders"]!.map((x) => Order.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_name": employeeName,
        "employee_code": employeeCode,
        "employee_type_id": employeeTypeId,
        "employee_type": employeeType,
        "total_sales_report": totalSalesReport,
        "total_qty_report":totalQty,
        "orders": orders?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$employeeId, $employeeName, $employeeCode,$employeeTypeId, $employeeType, $totalSalesReport, $totalQty, $orders, ";
  }
}

class Order {
  Order({
    this.orderId,
    this.createdAt,
    this.invoiceTotal,
  });

  final int? orderId;
  final String? createdAt;
  final num? invoiceTotal;

  Order copyWith({
    int? orderId,
    String? createdAt,
    num? invoiceTotal,
  }) {
    return Order(
      orderId: orderId ?? this.orderId,
      createdAt: createdAt ?? this.createdAt,
      invoiceTotal: invoiceTotal ?? this.invoiceTotal,
    );
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json["order_id"],
      createdAt: json["created_at"],
      invoiceTotal: json["invoice_total"],
    );
  }

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "created_at": createdAt,
        "invoice_total": invoiceTotal,
      };

  @override
  String toString() {
    return "$orderId, $createdAt, $invoiceTotal, ";
  }
}
