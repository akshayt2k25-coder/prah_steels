class Modeldealeroutstandingpaymentdetailedview {
  Modeldealeroutstandingpaymentdetailedview({
    this.id,
    this.orderType,
    this.paymentTerms,
    this.billingDate,
    this.totalAmount,
    this.attachments,
    this.orderItems,
    this.outstandingPayments,
    this.paymentSummary,
    this.createdAt,
  });

  final int? id;
  final String? orderType;
  final PaymentTerms? paymentTerms;
  final String? billingDate;
  final num? totalAmount;
  final List<dynamic>? attachments;
  final List<OrderItem>? orderItems;
  final OutstandingPayments? outstandingPayments;
  final PaymentSummary? paymentSummary;
  final String? createdAt;

  /// 👇 Safe getters
  int get safeId => id ?? 0;
  String get safeOrderType => orderType ?? "No data";
  String get safeBillingDate => billingDate ?? "No data";
  num get safeTotalAmount => totalAmount ?? 0;
  String get safeCreatedAt => createdAt ?? "No data";
  List<dynamic> get safeAttachments => attachments ?? [];
  List<OrderItem> get safeOrderItems => orderItems ?? [];

  factory Modeldealeroutstandingpaymentdetailedview.fromJson(
      Map<String, dynamic> json) {
    return Modeldealeroutstandingpaymentdetailedview(
      id: json["id"],
      orderType: json["order_type"],
      paymentTerms: json["payment_terms"] == null
          ? null
          : PaymentTerms.fromJson(json["payment_terms"]),
      billingDate: json["billing_date"],
      totalAmount: json["total_amount"],
      attachments: json["attachments"],
      orderItems: json["order_items"] == null
          ? null
          : List<OrderItem>.from(
              json["order_items"].map((x) => OrderItem.fromJson(x))),
      outstandingPayments: json["outstanding_payments"] == null
          ? null
          : OutstandingPayments.fromJson(json["outstanding_payments"]),
      paymentSummary: json["payment_summary"] == null
          ? null
          : PaymentSummary.fromJson(json["payment_summary"]),
      createdAt: json["created_at"],
    );
  }
}

class OrderItem {
  OrderItem({
    this.productId,
    this.productName,
    this.productCode,
    this.totalQuantity,
    this.balanceQuantity,
    this.totalPieces,
    this.totalTon,
    this.productDetails,
  });

  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalPieces;
  final num? totalTon;
  final dynamic balanceQuantity;
  final List<ProductDetail>? productDetails;

  int get safeProductId => productId ?? 0;
  String get safeProductName => productName ?? "No data";
  num get safeTotalQuantity => totalQuantity ?? 0;
  num get safeBalanceQuantity => balanceQuantity ?? 0;
  List<ProductDetail> get safeProductDetails => productDetails ?? [];

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json["product_id"],
      productName: json["product_name"],
      productCode: json["product_code"],
      totalQuantity: json["total_quantity"],
      totalPieces: json["total_pieces"],
      totalTon: json["total_ton"],
      balanceQuantity: json["balance_quantity"],
      productDetails: json["product_details"] == null
          ? null
          : List<ProductDetail>.from(
              json["product_details"].map((x) => ProductDetail.fromJson(x))),
    );
  }
}

class ProductDetail {
  ProductDetail({
    this.productTypeId,
    this.productType,
    this.pieces,
    this.tonnage,
    this.quantity,
    this.rate,
  });

  final int? productTypeId;
  final String? productType;
  final num? pieces;
  final num? tonnage;
  final num? quantity;
  final num? rate;
  int get safeProductTypeId => productTypeId ?? 0;
  num get safeQuantity => quantity ?? 0;
  num get safeRate => rate ?? 0;
  String get safeProductType => productType ?? "No data";

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
      productTypeId: json["product_type_id"],
      productType: json["product_type"],
      pieces: json["pieces"],
      tonnage: json["tonnage"],
      quantity: json["quantity"],
      rate: json["rate"],
    );
  }
}

class OutstandingPayments {
  OutstandingPayments({
    this.id,
    this.invoiceNumber,
    this.invoiceAmount,
    this.dueDate,
    this.commitments,
  });

  final int? id;
  final String? invoiceNumber;
  final num? invoiceAmount;
  final String? dueDate;
  final List<Commitment>? commitments;

  OutstandingPayments copyWith({
    int? id,
    String? invoiceNumber,
    num? invoiceAmount,
    String? dueDate,
    List<Commitment>? commitments,
  }) {
    return OutstandingPayments(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      invoiceAmount: invoiceAmount ?? this.invoiceAmount,
      dueDate: dueDate ?? this.dueDate,
      commitments: commitments ?? this.commitments,
    );
  }

  factory OutstandingPayments.fromJson(Map<String, dynamic> json) {
    return OutstandingPayments(
      id: json["id"],
      invoiceNumber: json["invoice_number"],
      invoiceAmount: json["invoice_amount"],
      dueDate: json["due_date"],
      commitments: json["commitments"] == null
          ? null
          : List<Commitment>.from(
              json["commitments"]!.map((x) => Commitment.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "invoice_number": invoiceNumber,
        "invoice_amount": invoiceAmount,
        "due_date": dueDate,
        "commitments": commitments?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$id, $invoiceNumber, $invoiceAmount, $dueDate, $commitments, ";
  }
}

class Commitment {
  Commitment({
    this.id,
    this.committedDate,
    this.committedAmount,
  });

  final int? id;
  final String? committedDate;
  final num? committedAmount;

  Commitment copyWith({
    int? id,
    String? committedDate,
    num? committedAmount,
  }) {
    return Commitment(
      id: id ?? this.id,
      committedDate: committedDate ?? this.committedDate,
      committedAmount: committedAmount ?? this.committedAmount,
    );
  }

  factory Commitment.fromJson(Map<String, dynamic> json) {
    return Commitment(
      id: json["id"],
      committedDate: json["committed_date"],
      committedAmount: json["committed_amount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "committed_date": committedDate,
        "committed_amount": committedAmount,
      };

  @override
  String toString() {
    return "$id, $committedDate, $committedAmount, ";
  }
}

class PaymentSummary {
  PaymentSummary({
    this.totalOutstandingAmount,
    this.payments,
  });

  final num? totalOutstandingAmount;
  final List<Payment>? payments;

  PaymentSummary copyWith({
    num? totalOutstandingAmount,
    List<Payment>? payments,
  }) {
    return PaymentSummary(
      totalOutstandingAmount:
          totalOutstandingAmount ?? this.totalOutstandingAmount,
      payments: payments ?? this.payments,
    );
  }

  factory PaymentSummary.fromJson(Map<String, dynamic> json) {
    return PaymentSummary(
      totalOutstandingAmount: json["total_outstanding_amount"],
      payments: json["payments"] == null
          ? null
          : List<Payment>.from(
              json["payments"]!.map((x) => Payment.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "total_outstanding_amount": totalOutstandingAmount,
        "payments": payments?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$totalOutstandingAmount, $payments, ";
  }
}

class Payment {
  Payment({
    this.paymentDate,
    this.paymentAmount,
    this.paymentDocumentNo,
  });

  final String? paymentDate;
  final num? paymentAmount;
  final String? paymentDocumentNo;

  Payment copyWith({
    String? paymentDate,
    num? paymentAmount,
    String? paymentDocumentNo,
  }) {
    return Payment(
      paymentDate: paymentDate ?? this.paymentDate,
      paymentAmount: paymentAmount ?? this.paymentAmount,
      paymentDocumentNo: paymentDocumentNo ?? this.paymentDocumentNo,
    );
  }

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      paymentDate: json["payment_date"],
      paymentAmount: json["payment_amount"],
      paymentDocumentNo: json["payment_document_no"],
    );
  }

  Map<String, dynamic> toJson() => {
        "payment_date": paymentDate,
        "payment_amount": paymentAmount,
        "payment_document_no": paymentDocumentNo,
      };

  @override
  String toString() {
    return "$paymentDate, $paymentAmount, $paymentDocumentNo, ";
  }
}

class PaymentTerms {
  PaymentTerms({
    this.id,
    this.name,
  });

  final int? id;
  final String? name;

  int get safeId => id ?? 0;
  String get safeName => name ?? "No data";

  factory PaymentTerms.fromJson(Map<String, dynamic> json) {
    return PaymentTerms(
      id: json["id"],
      name: json["name"],
    );
  }
}
