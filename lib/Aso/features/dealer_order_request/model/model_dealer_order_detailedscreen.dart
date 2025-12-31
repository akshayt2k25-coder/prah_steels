class ModelAsodealerorderrequestdetailedview {
  ModelAsodealerorderrequestdetailedview({
    this.id,
    this.orderType,
    this.paymentTerm,
    this.billingDate,
    this.attachment,
    this.totalAmount,
    this.additionalInformation,
    this.createdAt,
    this.orderItems,
    this.vehicleCategory,
    this.vehicleNumber,
    this.driverName,
    this.driverPhone,
    this.status,
    this.totalOutstandingPayments,
    this.dealerCode,
    this.dealerName,
  });

  final int? id;
  final String? orderType;
  final String? paymentTerm;
  final String? billingDate;
  final List<dynamic>? attachment;
  final num? totalAmount;
  final String? additionalInformation;
  final String? createdAt;
  final List<OrderItem>? orderItems;
  final String? vehicleCategory;
  final String? vehicleNumber;
  final String? driverName;
  final String? driverPhone;
  final String? status;
  final num? totalOutstandingPayments;
  final String? dealerCode;
  final String? dealerName;

  ModelAsodealerorderrequestdetailedview copyWith({
    int? id,
    String? orderType,
    String? paymentTerm,
    String? billingDate,
    List<dynamic>? attachment,
    num? totalAmount,
    String? additionalInformation,
    String? createdAt,
    List<OrderItem>? orderItems,
    String? vehicleCategory,
    String? vehicleNumber,
    String? driverName,
    String? driverPhone,
    String? status,
    num? totalOutstandingPayments,
    String? dealerCode,
    String? dealerName,
  }) {
    return ModelAsodealerorderrequestdetailedview(
      id: id ?? this.id,
      orderType: orderType ?? this.orderType,
      paymentTerm: paymentTerm ?? this.paymentTerm,
      billingDate: billingDate ?? this.billingDate,
      attachment: attachment ?? this.attachment,
      totalAmount: totalAmount ?? this.totalAmount,
      additionalInformation:
          additionalInformation ?? this.additionalInformation,
      createdAt: createdAt ?? this.createdAt,
      orderItems: orderItems ?? this.orderItems,
      vehicleCategory: vehicleCategory ?? this.vehicleCategory,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      status: status ?? this.status,
      totalOutstandingPayments:
          totalOutstandingPayments ?? this.totalOutstandingPayments,
      dealerCode: dealerCode ?? this.dealerCode,
      dealerName: dealerName ?? this.dealerName,
    );
  }

  factory ModelAsodealerorderrequestdetailedview.fromJson(
      Map<String, dynamic> json) {
    return ModelAsodealerorderrequestdetailedview(
      id: json["id"],
      orderType: json["order_type"],
      paymentTerm: json["payment_term"],
      billingDate: json["billing_date"],
      attachment: json["attachment"] == null
          ? []
          : List<dynamic>.from(json["attachment"]!.map((x) => x)),
      totalAmount: json["total_amount"],
      additionalInformation: json["additional_information"],
      createdAt: json["created_at"],
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"]!.map((x) => OrderItem.fromJson(x))),
      vehicleCategory: json["vehicle_category"],
      vehicleNumber: json["vehicle_number"],
      driverName: json["driver_name"],
      driverPhone: json["driver_phone"],
      status: json["status"],
      totalOutstandingPayments: json["total_outstanding_payments"],
      dealerCode: json["dealer_code"],
      dealerName: json["dealer_name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_type": orderType,
        "payment_term": paymentTerm,
        "billing_date": billingDate,
        "attachment": attachment?.map((x) => x).toList(),
        "total_amount": totalAmount,
        "additional_information": additionalInformation,
        "created_at": createdAt,
        "order_items": orderItems?.map((x) => x.toJson()).toList(),
        "vehicle_category": vehicleCategory,
        "vehicle_number": vehicleNumber,
        "driver_name": driverName,
        "driver_phone": driverPhone,
        "status": status,
        "total_outstanding_payments": totalOutstandingPayments,
        "dealer_code": dealerCode,
        "dealer_name": dealerName,
      };

  @override
  String toString() {
    return "$id, $orderType, $paymentTerm, $billingDate, $attachment, $totalAmount, $additionalInformation, $createdAt, $orderItems, $vehicleCategory, $vehicleNumber, $driverName, $driverPhone, $status, $totalOutstandingPayments, $dealerCode, $dealerName, ";
  }
}

class OrderItem {
  OrderItem({
    this.productId,
    this.productName,
    this.totalQuantity,
    this.productDetails,
  });

  final int? productId;
  final String? productName;
  final num? totalQuantity;
  final List<ProductDetail>? productDetails;

  OrderItem copyWith({
    int? productId,
    String? productName,
    num? totalQuantity,
    List<ProductDetail>? productDetails,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      productDetails: productDetails ?? this.productDetails,
    );
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json["product_id"],
      productName: json["product_name"],
      totalQuantity: json["total_quantity"],
      productDetails: json["product_details"] == null
          ? []
          : List<ProductDetail>.from(
              json["product_details"]!.map((x) => ProductDetail.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "total_quantity": totalQuantity,
        "product_details": productDetails?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$productId, $productName, $totalQuantity, $productDetails, ";
  }
}

class ProductDetail {
  ProductDetail({
    this.productTypeId,
    this.typeName,
    this.quantity,
    this.rate,
  });

  final int? productTypeId;
  final String? typeName;
  final num? quantity;
  final num? rate;

  ProductDetail copyWith({
    int? productTypeId,
    String? typeName,
    num? quantity,
    num? rate,
  }) {
    return ProductDetail(
      productTypeId: productTypeId ?? this.productTypeId,
      typeName: typeName ?? this.typeName,
      quantity: quantity ?? this.quantity,
      rate: rate ?? this.rate,
    );
  }

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
      productTypeId: json["product_type_id"],
      typeName: json["type_name"],
      quantity: json["quantity"],
      rate: json["rate"],
    );
  }

  Map<String, dynamic> toJson() => {
        "product_type_id": productTypeId,
        "type_name": typeName,
        "quantity": quantity,
        "rate": rate,
      };

  @override
  String toString() {
    return "$productTypeId, $typeName, $quantity, $rate, ";
  }
}
