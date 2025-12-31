class CreateOrderModel {
  CreateOrderModel({
    this.orderType,
    this.customerTypeId,
    this.leadId,
    this.dealerId,
    this.paymentTerms,
    this.creditdays,
    this.status,
    this.attachment,
    this.billingDate,
    this.deliveryDate,
    this.orderItems,
    this.totalAmount,
    this.scheme,
    this.vehicleCategory,
    this.vehicleType,
    this.vehicleNumber,
    this.driverName,
    this.driverPhone,
    this.additionalInformation,
  });

  final int? orderType;
  final int? customerTypeId;
  final int? leadId;
  final int? dealerId;
  final int? paymentTerms;
  final String? creditdays;
  final String? status;
  final List<String>? attachment;
  final String? billingDate;
  final String? deliveryDate;

  final List<OrderItem>? orderItems;
  final num? totalAmount;
  final String? scheme;
  final int? vehicleCategory;
  final String? vehicleType;
  final String? vehicleNumber;
  final String? driverName;
  final String? driverPhone;
  final String? additionalInformation;

  CreateOrderModel copyWith({
    int? orderType,
    int? customerTypeId,
    int? leadId,
    int? dealerId,
    int? paymentTerms,
    String? creditdays,
    String? status,
    List<String>? attachment,
    String? billingDate,
    String? deliveryDate,
    List<OrderItem>? orderItems,
    num? totalAmount,
    String? scheme,
    int? vehicleCategory,
    String? vehicleType,
    String? vehicleNumber,
    String? driverName,
    String? driverPhone,
    String? additionalInformation,
  }) {
    return CreateOrderModel(
      orderType: orderType ?? this.orderType,
      leadId: leadId ?? this.leadId,
      dealerId: dealerId ?? this.dealerId,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      creditdays: creditdays ?? this.creditdays,
      status: status ?? this.status,
      attachment: attachment ?? this.attachment,
      billingDate: billingDate ?? this.billingDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      orderItems: orderItems ?? this.orderItems,
      totalAmount: totalAmount ?? this.totalAmount,
      scheme: scheme ?? this.scheme,
      vehicleCategory: vehicleCategory ?? this.vehicleCategory,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      additionalInformation:
          additionalInformation ?? this.additionalInformation,
    );
  }

  factory CreateOrderModel.fromJson(Map<String, dynamic> json) {
    return CreateOrderModel(
      orderType: json["order_type"],
      customerTypeId: json["customer_type_id"],
      leadId: json["lead_id"],
      dealerId: json["dealer_id"],
      paymentTerms: json["payment_terms_id"],
      creditdays: json["credit_days"],
      status: json["status"],
      attachment: (json["attachment"] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      billingDate: json["billing_date"],
      deliveryDate: json["delivery_date"],
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"]!.map((x) => OrderItem.fromJson(x))),
      totalAmount: json["total_amount"],
      scheme: json["scheme"],
      vehicleCategory: json["vehicle_category_id"],
      vehicleType: json["vehicle_type"],
      vehicleNumber: json["vehicle_number"],
      driverName: json["driver_name"],
      driverPhone: json["driver_phone"],
      additionalInformation: json["additional_information"],
    );
  }

  Map<String, dynamic> toJson({bool isDurashine = false}) => {
        "order_type": orderType,
        "customer_type_id": customerTypeId,
        "lead_id": leadId,
        "dealer_id": dealerId,
        "payment_terms_id": paymentTerms,
        "credit_days": creditdays,
        "status": status,
        "attachment": attachment,
        "billing_date": billingDate,
        "delivery_date": deliveryDate,
        "order_items":
            orderItems?.map((x) => x.toJson(isDurashine: isDurashine)).toList(),
        "total_amount": totalAmount,
        "scheme": scheme,
        "vehicle_category_id": vehicleCategory,
        "vehicle_type": vehicleType,
        "vehicle_number": vehicleNumber,
        "driver_name": driverName,
        "driver_phone": driverPhone,
        "additional_information": additionalInformation,
      };
}

class OrderItem {
  OrderItem({
    this.productId,
    this.name,
    this.productCode,
    this.totalTonnage,
    this.totalQuantity,
    this.totalPieces,
    this.balanceQuantity,
    this.productDetails,
  });

  final int? productId;
  final String? name;
  final String? productCode;
  final num? totalTonnage;
  final num? totalQuantity;
  final num? totalPieces;
  final num? balanceQuantity;
  final List<ProductDetail>? productDetails;

  OrderItem copyWith({
    int? productId,
    String? name,
    num? totalTonnage,
    num? totalQuantity,
    num? totalPieces,
    List<ProductDetail>? productDetails,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      totalPieces: totalPieces ?? this.totalPieces,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      balanceQuantity: balanceQuantity ?? this.balanceQuantity,
      productDetails: productDetails ?? this.productDetails,
    );
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json["product_id"],
      productCode: json["product_code"],
      name: json["product_name"],
      totalTonnage: (json["total_ton"] as num?)?.toDouble(),
      totalQuantity: (json["total_quantity"] as num?)?.toDouble(),
      totalPieces: (json["total_pieces"] as num?)?.toDouble(),
      productDetails: json["product_details"] == null
          ? []
          : List<ProductDetail>.from(
              json["product_details"]!.map((x) => ProductDetail.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson({bool isDurashine = false}) => {
        "product_id": productId,
        "total_quantity": totalQuantity,
        "product_details": productDetails
            ?.map((x) => isDurashine ? x.toDuraJson() : x.toJson())
            .toList(),
      };

  @override
  String toString() {
    return "$productId, $productDetails, ";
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
