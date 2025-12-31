class Modeldealerallorderdetailedscreen {
  Modeldealerallorderdetailedscreen({
    this.id,
    this.orderType,
    this.dealer,
    this.paymentTerms,
    this.billingDate,
    this.deliveryDate,
    this.status,
    this.totalAmount,
    this.createdByDealer,
    this.dealerFlagOrder,
    this.attachments = const [],
    this.orderItems = const [],
    this.vehicle,
    this.additionalInformation,
    this.createdAt,
    this.updatedAt,
    this.trackOrder,
  });

  final int? id;
  final String? orderType;
  final Dealer? dealer;
  final PaymentTerms? paymentTerms;
  final String? billingDate;
  final String? deliveryDate;
  final String? status;
  final num? totalAmount;
  final String? additionalInformation;
  final num? createdByDealer;
  final String? dealerFlagOrder;
  final Vehicle? vehicle;
  final TrackOrder? trackOrder;
  final List<String> attachments;
  final List<OrderItem> orderItems;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Modeldealerallorderdetailedscreen copyWith({
    int? id,
    String? orderType,
    Dealer? dealer,
    PaymentTerms? paymentTerms,
    String? billingDate,
    String? deliveryDate,
    String? status,
    num? totalAmount,
    num? createdByDealer,
    String? dealerFlagOrder,
    List<String>? attachments,
    List<OrderItem>? orderItems,
    Vehicle? vehicle,
    String? additionalInformation,
    DateTime? createdAt,
    DateTime? updatedAt,
    TrackOrder? trackOrder,
  }) {
    return Modeldealerallorderdetailedscreen(
      id: id ?? this.id,
      orderType: orderType ?? this.orderType,
      dealer: dealer ?? this.dealer,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      billingDate: billingDate ?? this.billingDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      createdByDealer: createdByDealer ?? this.createdByDealer,
      dealerFlagOrder: dealerFlagOrder ?? this.dealerFlagOrder,
      attachments: attachments ?? this.attachments,
      orderItems: orderItems ?? this.orderItems,
      vehicle: vehicle ?? this.vehicle,
      additionalInformation:
          additionalInformation ?? this.additionalInformation,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      trackOrder: trackOrder ?? this.trackOrder,
    );
  }

  factory Modeldealerallorderdetailedscreen.fromJson(
      Map<String, dynamic> json) {
    String? parseString(String? value) {
      if (value == null ||
          value.trim().isEmpty ||
          value == "No Data" ||
          value == "Nill") {
        return null;
      }
      return value;
    }

    return Modeldealerallorderdetailedscreen(
      id: json["id"],
      orderType: parseString(json["order_type"]),
      dealer: json["dealer"] == null ? null : Dealer.fromJson(json["dealer"]),
      paymentTerms: json["payment_terms"] == null
          ? null
          : PaymentTerms.fromJson(json["payment_terms"]),
      billingDate: parseString(json["billing_date"]),
      deliveryDate: parseString(json["delivery_date"]),
      status: parseString(json["status"]),
      trackOrder: json["track_order"] == null
          ? null
          : TrackOrder.fromJson(json["track_order"]),
      totalAmount: json["total_amount"],
      createdByDealer: json["created_by_dealer"],
      dealerFlagOrder: parseString(json["dealer_flag_order"]),
      attachments: json["attachments"] == null
          ? []
          : List<String>.from(json["attachments"].map((x) => x)),
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"].map((x) => OrderItem.fromJson(x))),
      vehicle:
          json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
      additionalInformation: parseString(json["additional_information"]),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_type": orderType,
        "dealer": dealer?.toJson(),
        "payment_terms": paymentTerms?.toJson(),
        "billing_date": billingDate,
        "delivery_date": deliveryDate,
        "status": status,
        "total_amount": totalAmount,
        "created_by_dealer": createdByDealer,
        "dealer_flag_order": dealerFlagOrder,
        "attachments": attachments,
        "order_items": orderItems.map((x) => x.toJson()).toList(),
        "vehicle": vehicle?.toJson(),
        "additional_information": additionalInformation,
        "track_order": trackOrder?.toJson(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $orderType, $dealer, $paymentTerms,$billingDate, $deliveryDate,$status, $totalAmount,   $createdByDealer, $dealerFlagOrder, $attachments, $orderItems, $vehicle,$additionalInformation, $createdAt, $updatedAt, ";
  }
}

class TrackOrder {
  final String? acceptedTime;
  final String? rejectedTime;
  final String? dispatchedTime;
  final String? intransitTime;
  final String? deliveredTime;

  TrackOrder({
    this.acceptedTime,
    this.rejectedTime,
    this.dispatchedTime,
    this.intransitTime,
    this.deliveredTime,
  });

  // ✅ Factory constructor to parse JSON
  factory TrackOrder.fromJson(Map<String, dynamic> json) {
    return TrackOrder(
      acceptedTime: json["accepted_time"],
      rejectedTime: json["rejected_time"],
      dispatchedTime: json["dispatched_time"],
      intransitTime: json["intransit_time"],
      deliveredTime: json["delivered_time"],
    );
  }

  // ✅ Convert model to JSON
  Map<String, dynamic> toJson() {
    return {
      "accepted_time": acceptedTime,
      "rejected_time": rejectedTime,
      "dispatched_time": dispatchedTime,
      "intransit_time": intransitTime,
      "delivered_time": deliveredTime,
    };
  }

  TrackOrder copyWith({
    String? acceptedTime,
    String? rejectedTime,
    String? dispatchedTime,
    String? intransitTime,
    String? deliveredTime,
  }) {
    return TrackOrder(
      acceptedTime: acceptedTime ?? this.acceptedTime,
      rejectedTime: rejectedTime ?? this.rejectedTime,
      dispatchedTime: dispatchedTime ?? this.dispatchedTime,
      intransitTime: intransitTime ?? this.intransitTime,
      deliveredTime: deliveredTime ?? this.deliveredTime,
    );
  }
}

class Dealer {
  Dealer({
    this.id,
    this.name,
    this.code,
  });

  final int? id;
  final String? name;
  final String? code;

  Dealer copyWith({
    int? id,
    String? name,
    String? code,
  }) {
    return Dealer(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
    );
  }

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      id: json["id"],
      name: json["name"],
      code: json["code"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "code": code,
      };

  @override
  String toString() {
    return "$id, $name, $code, ";
  }
}

class OrderItem {
  OrderItem({
    this.productId,
    this.productName,
    this.totalQuantity,
    this.totalTon,
    this.productCode,
    this.productDetails = const [],
  });

  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalTon;
  final List<ProductDetail> productDetails;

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
      productCode: json["product_code"],
      totalTon: (json['total_ton'] as num?)?.toDouble() ?? 0,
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
        "product_details": productDetails.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$productId, $productName, $totalQuantity, $productDetails, ";
  }
}

class ProductDetail {
  ProductDetail({
    this.productId,
    this.productTypeId,
    this.productType,
    this.typeName,
    this.quantity,
    this.rate,
    this.pieces,
    this.tonnage,
  });

  final int? productId;
  final int? productTypeId;
  final String? productType;
  final String? typeName;
  final num? quantity;
  final num? rate;
  final num? pieces;
  final num? tonnage;

  ProductDetail copyWith({
    int? productId,
    int? productTypeId,
    String? productType,
    String? typeName,
    num? quantity,
    num? rate,
    num? tonnage,
    num? pieces,
  }) {
    return ProductDetail(
        productId: productId ?? this.productId,
        productTypeId: productTypeId ?? this.productTypeId,
        productType: productType ?? this.productType,
        typeName: typeName ?? this.typeName,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        tonnage: tonnage ?? this.tonnage,
        pieces: pieces ?? this.pieces);
  }

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
        productTypeId: json["product_type_id"],
        productType: json["product_type"],
        typeName: json["type_name"],
        quantity: json["quantity"],
        rate: json["rate"],
        pieces: json["pieces"],
        tonnage: json["tonnage"]);
  }

  Map<String, dynamic> toJson() => {
        "product_type_id": productTypeId,
        "type_name": typeName,
        "quantity": quantity,
        "rate": rate,
        "pieces": pieces,
        "tonnage": tonnage,
      };

  @override
  String toString() {
    return "$productTypeId,typeName: $typeName, quantity: $quantity, rate: $rate, ";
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
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };

  @override
  String toString() {
    return "$id, $name, ";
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
    return "$categoryId, $categoryName, $vehicleNumber, $driverName, $driverPhone, ";
  }
}
