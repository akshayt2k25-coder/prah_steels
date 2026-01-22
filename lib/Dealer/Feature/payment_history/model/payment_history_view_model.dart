class ModelPaymentHistorydetailedview {
  ModelPaymentHistorydetailedview({
    this.id,
    this.orderType,
    this.invoiceNumber,
    this.invoiceTotal,
    this.totalQuantity,
    this.paidAmount,
    this.outstandingPayment,
    this.paymentTerms,
    this.billingDate,
    this.vehicle,
    this.trackingStatus,
    this.additionalInformation,
    this.attachments = const [],
    this.orderItems = const [],
    this.createdAt,
  });

  final int? id;
  final String? orderType;
  final String? invoiceNumber;
  final String? additionalInformation;
  final num? invoiceTotal;
  final num? totalQuantity;
  final num? paidAmount;
  final num? outstandingPayment;
  final PaymentTerms? paymentTerms;
  final String? billingDate;
  final Vehicle? vehicle;
  final TrackingStatus? trackingStatus;
  final List<String> attachments;
  final List<OrderItem> orderItems;
  final String? createdAt;

  ModelPaymentHistorydetailedview copyWith({
    int? id,
    String? orderType,
    String? invoiceNumber,
    num? invoiceTotal,
    num? totalQuantity,
    num? paidAmount,
    num? outstandingPayment,
    PaymentTerms? paymentTerms,
    String? billingDate,
    Vehicle? vehicle,
    List<String>? attachments,
    List<OrderItem>? orderItems,
    String? createdAt,
    String? additionalInformation,
    TrackingStatus? trackingStatus,
  }) {
    return ModelPaymentHistorydetailedview(
        id: id ?? this.id,
        orderType: orderType ?? this.orderType,
        invoiceNumber: invoiceNumber ?? this.invoiceNumber,
        invoiceTotal: invoiceTotal ?? this.invoiceTotal,
        totalQuantity: totalQuantity ?? this.totalQuantity,
        paidAmount: paidAmount ?? this.paidAmount,
        outstandingPayment: outstandingPayment ?? this.outstandingPayment,
        paymentTerms: paymentTerms ?? this.paymentTerms,
        billingDate: billingDate ?? this.billingDate,
        vehicle: vehicle ?? this.vehicle,
        attachments: attachments ?? this.attachments,
        orderItems: orderItems ?? this.orderItems,
        createdAt: createdAt ?? this.createdAt,
        trackingStatus: trackingStatus ?? this.trackingStatus,
        additionalInformation:
            additionalInformation ?? this.additionalInformation);
  }

  factory ModelPaymentHistorydetailedview.fromJson(Map<String, dynamic> json) {
    return ModelPaymentHistorydetailedview(
      id: json["id"],
      orderType: json["order_type"] ?? "No Order type",
      invoiceNumber: json["invoice_number"],
      invoiceTotal: json["invoice_total"],
      totalQuantity: json["total_quantity"],
      paidAmount: json["paid_amount"],
      trackingStatus: json["tracking_status"] == null
          ? null
          : TrackingStatus.fromJson(json["tracking_status"]),
      additionalInformation: json['additional_information'],
      outstandingPayment: json["outstanding_payment"],
      paymentTerms: json["payment_terms"] == null
          ? null
          : PaymentTerms.fromJson(json["payment_terms"] ?? "No Data"),
      billingDate: json["billing_date"] ?? "No Billing date",
      vehicle:
          json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
      attachments: json["attachments"] == null
          ? []
          : List<String>.from(json["attachments"]!.map((x) => x)),
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"]!.map((x) => OrderItem.fromJson(x))),
      createdAt: json["created_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_type": orderType,
        "invoice_number": invoiceNumber,
        "invoice_total": invoiceTotal,
        "total_quantity": totalQuantity,
        "paid_amount": paidAmount,
        "outstanding_payment": outstandingPayment,
        "payment_terms": paymentTerms?.toJson(),
        "billing_date": billingDate,
        "tracking_status": trackingStatus?.toJson(),
        "additional_information": additionalInformation,
        "vehicle": vehicle?.toJson(),
        "attachments": attachments.map((x) => x).toList(),
        "order_items": orderItems.map((x) => x.toJson()).toList(),
        "created_at": createdAt,
      };

  @override
  String toString() {
    return "$id, $orderType, $invoiceNumber, $invoiceTotal, $totalQuantity, $paidAmount, $outstandingPayment, $paymentTerms, $billingDate, $vehicle, $attachments, $orderItems, $createdAt";
  }
}

class OrderItem {
  OrderItem( {
    this.productId,
    this.productName,
    this.totalQuantity,
    this.totalPieces,
    this.balanceQuantity,
    this.productCode,
    this.totalTon, 
    this.productDetails = const [],
  });

  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalPieces;
  final num? totalTon;
  final num? balanceQuantity;
  final List<ProductDetail> productDetails;

  OrderItem copyWith({
    int? productId,
    String? productName,
    String? productCode,
    num? totalQuantity,
    num? totalPieces,
    num? totalTon,
    num? balanceQuantity,
    List<ProductDetail>? productDetails,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productCode: productCode ?? this.productCode,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      totalPieces: totalPieces ?? this.totalPieces,
      totalTon: totalTon ?? this.totalTon,
      balanceQuantity: balanceQuantity ?? this.balanceQuantity,
      productDetails: productDetails ?? this.productDetails,
    );
  }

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
          ? []
          : List<ProductDetail>.from(
              json["product_details"]!.map((x) => ProductDetail.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "total_quantity": totalQuantity,
        "balance_quantity": balanceQuantity,
        "product_details": productDetails.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$productId, $productName, $totalQuantity, $balanceQuantity, $productDetails";
  }
}

class ProductDetail {
  ProductDetail({
    this.productId,
    this.productTypeId,
    this.typeName,
    this.quantity,
    this.rate,
    this.pieces,
    this.tonnage,
    this.singleTon, 
  });

  final int? productId;
  final int? productTypeId;
  final String? typeName;
  final num? quantity;
  final num? rate;
  final num? pieces;
  final num? tonnage;
  final num? singleTon;

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
        productId: json["product_id"],
        productTypeId: json["product_type_id"],
        typeName: json["type_name"],
        quantity: json["quantity"],
        rate: json["rate"],
        pieces: json["pieces"],
        tonnage: json["tonnage"]);
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_type_id": productTypeId,
        "type_name": typeName,
        "quantity": quantity,
        "rate": rate,
        "pieces": pieces,
        "tonnage": tonnage,
      };
  Map<String, dynamic> toDuraJson() => {
        "product_id": productId,
        "product_type_id": productTypeId,
        "type_name": typeName,
        "rate": rate,
        "pieces": pieces,
        "tonnage": tonnage,
      };

  ProductDetail copyWith({
    int? productId,
    int? productTypeId,
    String? typeName,
    num? quantity,
    num? rate,
    num? tonnage,
    num? pieces,
    num? singleTon,
  }) {
    return ProductDetail(
        productId: productId ?? this.productId,
        productTypeId: productTypeId ?? this.productTypeId,
        typeName: typeName ?? this.typeName,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        tonnage: tonnage ?? this.tonnage,
        pieces: pieces ?? this.pieces,
        singleTon: singleTon??this.singleTon
        );
  }

  @override
  String toString() {
    return 'ProductDetail(productId: $productId, productTypeId: $productTypeId,typeName: $typeName, quantity: $quantity, rate: $rate,)';
  }
}

class PaymentTerms {
  PaymentTerms({
    this.id,
    this.name,
  });

  final int? id;
  final String? name;

  PaymentTerms copyWith({
    int? id,
    String? name,
  }) {
    return PaymentTerms(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  factory PaymentTerms.fromJson(Map<String, dynamic> json) {
    return PaymentTerms(
      id: json["id"],
      name: json["name"] ?? "No Data",
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };

  @override
  String toString() {
    return "$id, $name";
  }
}

class TrackingStatus {
  final String? pendingTime;
  final String? acceptedTime;
  final String? rejectedTime;
  final String? dispatchedTime;
  final String? intransitTime;
  final String? deliveredTime;

  TrackingStatus({
    this.pendingTime,
    this.acceptedTime,
    this.rejectedTime,
    this.dispatchedTime,
    this.intransitTime,
    this.deliveredTime,
  });

  factory TrackingStatus.fromJson(Map<String, dynamic> json) {
    return TrackingStatus(
      pendingTime: json["pending_time"],
      acceptedTime: json["accepted_time"],
      rejectedTime: json["rejected_time"],
      dispatchedTime: json["dispatched_time"],
      intransitTime: json["intransit_time"],
      deliveredTime: json["delivered_time"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "pending_time": pendingTime,
      "accepted_time": acceptedTime,
      "rejected_time": rejectedTime,
      "dispatched_time": dispatchedTime,
      "intransit_time": intransitTime,
      "delivered_time": deliveredTime,
    };
  }
}

class Vehicle {
  Vehicle({
    this.categoryId,
    this.categoryName,
    this.vehicleNumber,
    this.driverName,
    this.driverPhone,
  });

  final int? categoryId;
  final String? categoryName;
  final String? vehicleNumber;
  final String? driverName;
  final String? driverPhone;

  Vehicle copyWith({
    int? categoryId,
    String? categoryName,
    String? vehicleNumber,
    String? driverName,
    String? driverPhone,
  }) {
    return Vehicle(
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
    );
  }

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      categoryId: json["category_id"],
      categoryName: json["category_name"],
      vehicleNumber: json["vehicle_number"],
      driverName: json["driver_name"],
      driverPhone: json["driver_phone"],
    );
  }

  Map<String, dynamic> toJson() => {
        "category_id": categoryId,
        "category_name": categoryName,
        "vehicle_number": vehicleNumber,
        "driver_name": driverName,
        "driver_phone": driverPhone,
      };

  @override
  String toString() {
    return "$categoryId, $categoryName, $vehicleNumber, $driverName, $driverPhone";
  }
}
