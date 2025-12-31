// class ModelAsooutstandingpaymentdeatiledscreen {
//   ModelAsooutstandingpaymentdeatiledscreen({
//     this.id,
//     this.orderId,
//     this.orderType,
//     this.paymentTerm,
//     this.billingDate,
//     this.totalAmount,
//     this.additionalInformation,
//     this.createdAt,
//     this.orderItems,
//     this.vehicleCategory,
//     this.vehicleNumber,
//     this.driverName,
//     this.driverPhone,
//     this.outstandingPayment,
//     this.dealer,
//   });
//   final int? id;
//   final int? orderId;
//   final String? orderType;
//   final String? paymentTerm;
//   final String? billingDate;
//   final num? totalAmount;
//   final String? additionalInformation;
//   final String? createdAt;
//   final List<OrderItem>? orderItems;
//   final String? vehicleCategory;
//   final String? vehicleNumber;
//   final String? driverName;
//   final String? driverPhone;
//   final OutstandingPayment? outstandingPayment;
//   final Dealer? dealer;

//   ModelAsooutstandingpaymentdeatiledscreen copyWith({
//     int? id,
//     int? orderId,
//     String? orderType,
//     String? paymentTerm,
//     String? billingDate,
//     num? totalAmount,
//     String? additionalInformation,
//     String? createdAt,
//     List<OrderItem>? orderItems,
//     String? vehicleCategory,
//     String? vehicleNumber,
//     String? driverName,
//     String? driverPhone,
//     OutstandingPayment? outstandingPayment,
//     Dealer? dealer,
//   }) {
//     return ModelAsooutstandingpaymentdeatiledscreen(
//       id: id ?? this.id,
//       orderId: orderId ?? this.orderId,
//       orderType: orderType ?? this.orderType,
//       paymentTerm: paymentTerm ?? this.paymentTerm,
//       billingDate: billingDate ?? this.billingDate,
//       totalAmount: totalAmount ?? this.totalAmount,
//       additionalInformation:
//           additionalInformation ?? this.additionalInformation,
//       createdAt: createdAt ?? this.createdAt,
//       orderItems: orderItems ?? this.orderItems,
//       vehicleCategory: vehicleCategory ?? this.vehicleCategory,
//       vehicleNumber: vehicleNumber ?? this.vehicleNumber,
//       driverName: driverName ?? this.driverName,
//       driverPhone: driverPhone ?? this.driverPhone,
//       outstandingPayment: outstandingPayment ?? this.outstandingPayment,
//       dealer: dealer ?? this.dealer,
//     );
//   }

//   factory ModelAsooutstandingpaymentdeatiledscreen.fromJson(
//       Map<String, dynamic> json) {
//     return ModelAsooutstandingpaymentdeatiledscreen(
//       id: json["id"],
//       orderId: json["order_id"],
//       orderType: json["order_type"],
//       paymentTerm: json["payment_term"],
//       billingDate: json["billing_date"],
//       totalAmount: json["total_amount"],
//       additionalInformation: json["additional_information"],
//       createdAt: json["created_at"],
//       orderItems: json["order_items"] == null
//           ? null
//           : List<OrderItem>.from(
//               json["order_items"]!.map((x) => OrderItem.fromJson(x))),
//       vehicleCategory: json["vehicle_category"],
//       vehicleNumber: json["vehicle_number"],
//       driverName: json["driver_name"],
//       driverPhone: json["driver_phone"],
//       outstandingPayment: json["outstanding_payment"] == null
//           ? null
//           : OutstandingPayment.fromJson(json["outstanding_payment"]),
//       dealer: json["dealer"] == null ? null : Dealer.fromJson(json["dealer"]),
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "order_id": orderId,
//         "order_type": orderType,
//         "payment_term": paymentTerm,
//         "billing_date": billingDate,
//         "total_amount": totalAmount,
//         "additional_information": additionalInformation,
//         "created_at": createdAt,
//         "order_items": orderItems?.map((x) => x?.toJson()).toList(),
//         "vehicle_category": vehicleCategory,
//         "vehicle_number": vehicleNumber,
//         "driver_name": driverName,
//         "driver_phone": driverPhone,
//         "outstanding_payment": outstandingPayment?.toJson(),
//         "dealer": dealer?.toJson(),
//       };

//   @override
//   String toString() {
//     return "$id,$orderId, $orderType, $paymentTerm, $billingDate, $totalAmount, $additionalInformation, $createdAt, $orderItems, $vehicleCategory, $vehicleNumber, $driverName, $driverPhone, $outstandingPayment, $dealer, ";
//   }
// }

// class Dealer {
//   Dealer({
//     this.id,
//     this.name,
//     this.code,
//   });

//   final int? id;
//   final String? name;
//   final String? code;

//   Dealer copyWith({
//     int? id,
//     String? name,
//     String? code,
//   }) {
//     return Dealer(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       code: code ?? this.code,
//     );
//   }

//   factory Dealer.fromJson(Map<String, dynamic> json) {
//     return Dealer(
//       id: json["id"],
//       name: json["name"],
//       code: json["code"],
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "code": code,
//       };

//   @override
//   String toString() {
//     return "$id, $name, $code, ";
//   }
// }

// class OrderItem {
//   OrderItem({
//     this.productId,
//     this.productName,
//     this.totalQuantity,
//     this.productDetails,
//   });

//   final int? productId;
//   final String? productName;
//   final num? totalQuantity;
//   final List<ProductDetail>? productDetails;

//   OrderItem copyWith({
//     int? productId,
//     String? productName,
//     int? totalQuantity,
//     List<ProductDetail>? productDetails,
//   }) {
//     return OrderItem(
//       productId: productId ?? this.productId,
//       productName: productName ?? this.productName,
//       totalQuantity: totalQuantity ?? this.totalQuantity,
//       productDetails: productDetails ?? this.productDetails,
//     );
//   }

//   factory OrderItem.fromJson(Map<String, dynamic> json) {
//     return OrderItem(
//       productId: json["product_id"],
//       productName: json["product_name"],
//       totalQuantity: json["total_quantity"],
//       productDetails: json["product_details"] == null
//           ? null
//           : List<ProductDetail>.from(
//               json["product_details"]!.map((x) => ProductDetail.fromJson(x))),
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "product_id": productId,
//         "product_name": productName,
//         "total_quantity": totalQuantity,
//         "product_details": productDetails?.map((x) => x?.toJson()).toList(),
//       };

//   @override
//   String toString() {
//     return "$productId, $productName, $totalQuantity, $productDetails, ";
//   }
// }

// class ProductDetail {
//   ProductDetail({
//     this.productTypeId,
//     this.typeName,
//     this.quantity,
//     this.rate,
//   });

//   final int? productTypeId;
//   final String? typeName;
//   final num? quantity;
//   final num? rate;

//   ProductDetail copyWith({
//     int? productTypeId,
//     String? typeName,
//     int? quantity,
//     int? rate,
//   }) {
//     return ProductDetail(
//       productTypeId: productTypeId ?? this.productTypeId,
//       typeName: typeName ?? this.typeName,
//       quantity: quantity ?? this.quantity,
//       rate: rate ?? this.rate,
//     );
//   }

//   factory ProductDetail.fromJson(Map<String, dynamic> json) {
//     return ProductDetail(
//       productTypeId: json["product_type_id"],
//       typeName: json["type_name"],
//       quantity: json["quantity"],
//       rate: json["rate"],
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "product_type_id": productTypeId,
//         "type_name": typeName,
//         "quantity": quantity,
//         "rate": rate,
//       };

//   @override
//   String toString() {
//     return "$productTypeId, $typeName, $quantity, $rate, ";
//   }
// }

// class OutstandingPayment {
//   OutstandingPayment({
//     this.invoiceNumber,
//     this.invoiceDate,
//     this.dueDate,
//     this.invoiceTotal,
//     this.paidAmount,
//     this.outstandingAmount,
//     this.paymentDate,
//     this.paymentAmountApplied,
//     this.status,
//   });

//   final String? invoiceNumber;
//   final String? invoiceDate;
//   final String? dueDate;
//   final num? invoiceTotal;
//   final num? paidAmount;
//   final num? outstandingAmount;
//   final String? paymentDate;
//   final int? paymentAmountApplied;
//   final String? status;

//   OutstandingPayment copyWith({
//     String? invoiceNumber,
//     String? invoiceDate,
//     String? dueDate,
//     num? invoiceTotal,
//     num? paidAmount,
//     num? outstandingAmount,
//     String? paymentDate,
//     int? paymentAmountApplied,
//     String? status,
//   }) {
//     return OutstandingPayment(
//       invoiceNumber: invoiceNumber ?? this.invoiceNumber,
//       invoiceDate: invoiceDate ?? this.invoiceDate,
//       dueDate: dueDate ?? this.dueDate,
//       invoiceTotal: invoiceTotal ?? this.invoiceTotal,
//       paidAmount: paidAmount ?? this.paidAmount,
//       outstandingAmount: outstandingAmount ?? this.outstandingAmount,
//       paymentDate: paymentDate ?? this.paymentDate,
//       paymentAmountApplied: paymentAmountApplied ?? this.paymentAmountApplied,
//       status: status ?? this.status,
//     );
//   }

//   factory OutstandingPayment.fromJson(Map<String, dynamic> json) {
//     return OutstandingPayment(
//       invoiceNumber: json["invoice_number"],
//       invoiceDate: json["invoice_date"],
//       dueDate: json["due_date"],
//       invoiceTotal: json["invoice_total"] != null
//           ? (json["invoice_total"] as num).toDouble()
//           : 0.0,
//       paidAmount: json["paid_amount"] != null
//           ? (json["paid_amount"] as num).toDouble()
//           : 0.0,
//       outstandingAmount: json["outstanding_amount"] != null
//           ? (json["outstanding_amount"] as num).toDouble()
//           : 0.0,
//       paymentDate: json["payment_date"],
//       paymentAmountApplied: json["payment_amount_applied"],
//       status: json["status"],
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "invoice_number": invoiceNumber,
//         "invoice_date": invoiceDate,
//         "due_date": dueDate,
//         "invoice_total": invoiceTotal,
//         "paid_amount": paidAmount,
//         "outstanding_amount": outstandingAmount,
//         "payment_date": paymentDate,
//         "payment_amount_applied": paymentAmountApplied,
//         "status": status,
//       };

//   @override
//   String toString() {
//     return "$invoiceNumber, $invoiceDate, $dueDate, $invoiceTotal, $paidAmount, $outstandingAmount, $paymentDate, $paymentAmountApplied, $status, ";
//   }
// }
class ModelAsooutstandingpaymentdeatiledscreen {
  ModelAsooutstandingpaymentdeatiledscreen({
    this.id,
    this.orderId,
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
    this.outstandingPayment,
    this.commitmentData,
    this.dealer,
  });

  final int? id;
  final int? orderId;
  final dynamic orderType;
  final dynamic paymentTerm;
  final dynamic billingDate;
  final dynamic attachment;
  final dynamic totalAmount;
  final dynamic additionalInformation;
  final String? createdAt;
  final List<OrderItem>? orderItems;
  final dynamic vehicleCategory;
  final dynamic vehicleNumber;
  final dynamic driverName;
  final dynamic driverPhone;
  final OutstandingPayment? outstandingPayment;
  final List<CommitmentDatum>? commitmentData;
  final Dealer? dealer;

  factory ModelAsooutstandingpaymentdeatiledscreen.fromJson(Map<String, dynamic> json) {
    return ModelAsooutstandingpaymentdeatiledscreen(
      id: json["id"],
      orderId: json["order_id"],
      orderType: json["order_type"],
      paymentTerm: json["payment_term"],
      billingDate: json["billing_date"],
      attachment: json["attachment"],
      totalAmount: json["total_amount"],
      additionalInformation: json["additional_information"],
      createdAt: json["created_at"],
      orderItems: json["order_items"] == null ? [] : List<OrderItem>.from(json["order_items"].map((x) => OrderItem.fromJson(x))),
      vehicleCategory: json["vehicle_category"],
      vehicleNumber: json["vehicle_number"],
      driverName: json["driver_name"],
      driverPhone: json["driver_phone"],
      outstandingPayment: json["outstanding_payment"] == null ? null : OutstandingPayment.fromJson(json["outstanding_payment"]),
      commitmentData: json["commitment_data"] == null ? [] : List<CommitmentDatum>.from(json["commitment_data"].map((x) => CommitmentDatum.fromJson(x))),
      dealer: json["dealer"] == null ? null : Dealer.fromJson(json["dealer"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "order_type": orderType,
    "payment_term": paymentTerm,
    "billing_date": billingDate,
    "attachment": attachment,
    "total_amount": totalAmount,
    "additional_information": additionalInformation,
    "created_at": createdAt,
    "order_items": orderItems?.map((x) => x.toJson()).toList(),
    "vehicle_category": vehicleCategory,
    "vehicle_number": vehicleNumber,
    "driver_name": driverName,
    "driver_phone": driverPhone,
    "outstanding_payment": outstandingPayment?.toJson(),
    "commitment_data": commitmentData?.map((x) => x.toJson()).toList(),
    "dealer": dealer?.toJson(),
  };
}

// CommitmentDatum
class CommitmentDatum {
  CommitmentDatum({
    this.id,
    this.committedDate,
    this.committedAmount,
    this.notificationStatus,
  });

  final int? id;
  final String? committedDate;
  final int? committedAmount;
  final String? notificationStatus;

  factory CommitmentDatum.fromJson(Map<String, dynamic> json) => CommitmentDatum(
    id: json["id"],
    committedDate: json["committed_date"],
    committedAmount: json["committed_amount"],
    notificationStatus: json["notification_status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "committed_date": committedDate,
    "committed_amount": committedAmount,
    "notification_status": notificationStatus,
  };
}

// Dealer
class Dealer {
  Dealer({
    this.id,
    this.name,
    this.code,
  });

  final int? id;
  final String? name;
  final String? code;

  factory Dealer.fromJson(Map<String, dynamic> json) => Dealer(
    id: json["id"],
    name: json["name"],
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "code": code,
  };
}

// OrderItem
class OrderItem {
  OrderItem({
    this.productId,
    this.productName,
    this.totalQuantity,
    this.productDetails,
    this.productCode,
    this.totalPieces,
    this.totalTon,
  });

  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalTon;
  final num? totalPieces;
  final List<ProductDetail>? productDetails;

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    productId: json["product_id"],
    productName: json["product_name"],
    productCode: json["product_code"],
    totalQuantity: (json["total_quantity"] ?? 0).toDouble(),
    totalPieces: (json["total_pieces"] ?? 0).toDouble(),
    totalTon: (json["total_ton"] ?? 0).toDouble(),
    productDetails: json["product_details"] == null ? [] : List<ProductDetail>.from(json["product_details"].map((x) => ProductDetail.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "product_name": productName,
    "total_quantity": totalQuantity,
    "product_details": productDetails?.map((x) => x.toJson()).toList(),
  };
}

// ProductDetail
class ProductDetail {
  ProductDetail( {
    this.productTypeId,
    this.typeName,
    this.quantity,
    this.rate,
    this.pieces, this.ton,
  });

  final int? productTypeId;
  final String? typeName;
  final num? quantity;
  final num? rate;
  final num? pieces;
  final num? ton;

  factory ProductDetail.fromJson(Map<String, dynamic> json) => ProductDetail(
    productTypeId: json["product_type_id"],
    typeName: json["type_name"],
    pieces: json["pieces"],
    ton: json["tonnage"],
    quantity: (json["quantity"] ?? 0).toDouble(),
    rate: (json["rate"] ?? 0).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "product_type_id": productTypeId,
    "type_name": typeName,
    "quantity": quantity,
    "rate": rate,
  };
}

// OutstandingPayment
class OutstandingPayment {
  OutstandingPayment({
    this.outstandingPaymentId,
    this.invoiceNumber,
    this.invoiceDate,
    this.dueDate,
    this.invoiceTotal,
    this.paidAmount,
    this.outstandingAmount,
    this.paymentDocNumber,
    this.paymentDate,
    this.paymentAmountApplied,
    this.status,
  });

  final int? outstandingPaymentId;
  final String? invoiceNumber;
  final String? invoiceDate;
  final String? dueDate;
  final int? invoiceTotal;
  final int? paidAmount;
  final num? outstandingAmount;
  final dynamic paymentDocNumber;
  final dynamic paymentDate;
  final int? paymentAmountApplied;
  final String? status;

  factory OutstandingPayment.fromJson(Map<String, dynamic> json) => OutstandingPayment(
    outstandingPaymentId: json["outstanding_payment_id"],
    invoiceNumber: json["invoice_number"],
    invoiceDate: json["invoice_date"],
    dueDate: json["due_date"],
    invoiceTotal: json["invoice_total"],
    paidAmount: json["paid_amount"],
    outstandingAmount: json["outstanding_amount"],
    paymentDocNumber: json["payment_doc_number"],
    paymentDate: json["payment_date"],
    paymentAmountApplied: json["payment_amount_applied"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "outstanding_payment_id": outstandingPaymentId,
    "invoice_number": invoiceNumber,
    "invoice_date": invoiceDate,
    "due_date": dueDate,
    "invoice_total": invoiceTotal,
    "paid_amount": paidAmount,
    "outstanding_amount": outstandingAmount,
    "payment_doc_number": paymentDocNumber,
    "payment_date": paymentDate,
    "payment_amount_applied": paymentAmountApplied,
    "status": status,
  };
}
