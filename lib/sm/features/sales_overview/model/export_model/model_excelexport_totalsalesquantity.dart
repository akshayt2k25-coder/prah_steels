class ModelExcelexportTotalsalesquantity {
  ModelExcelexportTotalsalesquantity({
    this.employeeName,
    this.employeeCode,
    this.invoiceTotal,
    this.invoiceQuantity,
    this.invoiceDate,
    this.invoiceNumber,
    this.orderCreatedAt,
    this.paymentTerms,
    this.creditDays,
    this.orderItems,
  });

  final String? employeeName;
  final String? employeeCode;
  final num? invoiceTotal;
  final num? invoiceQuantity;
  final String? invoiceDate;
  final String? invoiceNumber;
  final String? orderCreatedAt;
  final String? paymentTerms;
  final String? creditDays;
  final String? orderItems;

  // Safe getters
  String get safeEmployeeName => employeeName ?? "";
  String get safeEmployeeCode => employeeCode ?? "";
  String get safeInvoiceTotal => invoiceTotal?.toString() ?? "0";
  String get safeInvoiceQuantity => invoiceQuantity?.toString() ?? "0";
  String get safeInvoiceDate => invoiceDate ?? "";
  String get safeInvoiceNumber => invoiceNumber ?? "";
  String get safeOrderCreatedAt => orderCreatedAt ?? "";
  String get safePaymentTerms => paymentTerms ?? "";
  String get safeCreditDays => creditDays ?? "";
  String get safeOrderItems => orderItems ?? "";

  // Optional: copyWith
  ModelExcelexportTotalsalesquantity copyWith({
    String? employeeName,
    String? employeeCode,
    num? invoiceTotal,
    num? invoiceQuantity,
    String? invoiceDate,
    String? invoiceNumber,
    String? orderCreatedAt,
    String? paymentTerms,
    String? creditDays,
    String? orderItems,
  }) {
    return ModelExcelexportTotalsalesquantity(
      employeeName: employeeName ?? this.employeeName,
      employeeCode: employeeCode ?? this.employeeCode,
      invoiceTotal: invoiceTotal ?? this.invoiceTotal,
      invoiceQuantity: invoiceQuantity ?? this.invoiceQuantity,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      orderCreatedAt: orderCreatedAt ?? this.orderCreatedAt,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      creditDays: creditDays ?? this.creditDays,
      orderItems: orderItems ?? this.orderItems,
    );
  }

  factory ModelExcelexportTotalsalesquantity.fromJson(Map<String, dynamic> json) {
  return ModelExcelexportTotalsalesquantity(
    employeeName: json["employee_name"] ?? "Nil",
    employeeCode: json["employee_code"] ?? "Nil",
    invoiceTotal: (json["invoice_total"] ?? 0) as num,
    invoiceQuantity: (json["invoice_quantity"] ?? 0) as num,
    invoiceDate: json["invoice_date"] ?? "Nil",
    invoiceNumber: json["invoice_number"] ?? "Nil",
    orderCreatedAt: json["order_created_at"] ?? "Nil",
    paymentTerms: json["payment_terms"] ?? "Nil",
    creditDays: json["credit_days"] ?? "0 days", // ← If it's stored as a String, use "0"
    orderItems: json["order_items"] ?? "Nil",
  );
}


  Map<String, dynamic> toJson() => {
        "employee_name": employeeName,
        "employee_code": employeeCode,
        "invoice_total": invoiceTotal,
        "invoice_quantity": invoiceQuantity,
        "invoice_date": invoiceDate,
        "invoice_number": invoiceNumber,
        "order_created_at": orderCreatedAt,
        "payment_terms": paymentTerms,
        "credit_days": creditDays,
        "order_items": orderItems,
      };
}
