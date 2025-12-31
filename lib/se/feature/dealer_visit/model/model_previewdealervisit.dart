class ModelViewdealervisit {
  ModelViewdealervisit({
    this.dealerVisitId,
    this.dealerName,
    this.dealerCode,
    this.district,
    this.aso,
    this.purposeOfVisit,
    this.itemType,
    this.stockDetails = const [],
    this.attachments = const [],
    this.remarks,
    this.newOrder,
    this.order,
  });

  final int? dealerVisitId;
  final String? dealerName;
  final String? dealerCode;
  final String? district;
  final String? aso;
  final String? purposeOfVisit;
  final String? itemType;
  final List<StockDetail> stockDetails;
  final List<String> attachments;
  final String? remarks;
  final String? newOrder;
  final Order? order;

  factory ModelViewdealervisit.fromJson(Map<String, dynamic> json) {
    return ModelViewdealervisit(
      dealerVisitId: json["dealer_visit_id"],
      dealerName: json["dealer_name"],
      dealerCode: json["dealer_code"],
      district: json["district"],
      aso: json["aso"],
      purposeOfVisit: json["purpose_of_visit"],
      itemType: json["item_type"],
      stockDetails: json["stock_details"] == null
          ? []
          : List<StockDetail>.from(
              json["stock_details"].map((x) => StockDetail.fromJson(x))),
      attachments: json["attachments"] == null
          ? []
          : List<String>.from(json["attachments"]),
      remarks: json["remarks"],
      newOrder: json["new_order"],
      order: json["order"] == null ? null : Order.fromJson(json["order"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "dealer_visit_id": dealerVisitId,
        "dealer_name": dealerName,
        "dealer_code": dealerCode,
        "district": district,
        "aso": aso,
        "purpose_of_visit": purposeOfVisit,
        "item_type": itemType,
        "stock_details": stockDetails.map((x) => x.toJson()).toList(),
        "attachments": attachments,
        "remarks": remarks,
        "new_order": newOrder,
        "order": order?.toJson(),
      };
}

class Order {
  Order({
    this.orderType,
    this.customerType,
    this.customerPhone,
    this.customerName,
    this.address,
    this.paymentType,
    this.creditDays,
    this.billingDate,
    this.deliveryDate,
    this.productDetails = const [],
    this.totalQuantity,
    this.totalAmount,
    this.vehicleCategory,
    this.vehicleNumber,
    this.driverName,
    this.driverPhone,
    this.additionalInfo,
    this.attachment,
  });

  final String? orderType;
  final String? customerType;
  final String? customerPhone;
  final String? customerName;
  final String? address;
  final String? paymentType;
  final String? creditDays;
  final String? billingDate;
  final String? deliveryDate;
  final List<OrderProductDetail> productDetails;
  final num? totalQuantity;
  final num? totalAmount;
  final String? vehicleCategory;
  final String? vehicleNumber;
  final String? driverName;
  final String? driverPhone;
  final String? additionalInfo;
  final List<String>? attachment;

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderType: json["order_type"],
      customerType: json["customer_type"],
      customerPhone: json["customer_phone"],
      customerName: json["customer_name"],
      address: json["address"],
      paymentType: json["payment_type"],
      creditDays: json["credit_days"],
      billingDate: json["billing_date"],
      deliveryDate: json["delivery_date"],
      productDetails: json["product_details"] == null
          ? []
          : List<OrderProductDetail>.from(json["product_details"]
              .map((x) => OrderProductDetail.fromJson(x))),
      totalQuantity: (json["total_quantity"] as num?)?.toDouble(),
      totalAmount: json["total_amount"],
      vehicleCategory: json["vehicle_category"],
      vehicleNumber: json["vehicle_number"],
      driverName: json["driver_name"],
      driverPhone: json["driver_phone"],
      additionalInfo: json["additional_info"],
      attachment: (json["attachments"] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        "order_type": orderType,
        "customer_type": customerType,
        "customer_phone": customerPhone,
        "customer_name": customerName,
        "address": address,
        "payment_type": paymentType,
        "credit_days": creditDays,
        "billing_date": billingDate,
        "delivery_date": deliveryDate,
        "product_details": productDetails.map((x) => x.toJson()).toList(),
        "total_quantity": totalQuantity,
        "total_amount": totalAmount,
        "vehicle_category": vehicleCategory,
        "vehicle_number": vehicleNumber,
        "driver_name": driverName,
        "driver_phone": driverPhone,
        "additional_info": additionalInfo,
        "attachments": attachment,
      };
}

class OrderProductDetail {
  OrderProductDetail( {
    this.productId,
    this.productName,
    this.productCode,
    this.totalQuantity,
    this.totalTonage, 
    this.totalPieces,
    this.productDetails = const [],
  });

  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final num? totalTonage;
   final num? totalPieces;
  final List<ProductDetailProductDetail> productDetails;

  factory OrderProductDetail.fromJson(Map<String, dynamic> json) {
    return OrderProductDetail(
      productId: json["product_id"],
      productName: json["product_name"],
      productCode: json["product_code"],
      totalQuantity: (json["total_quantity"] as num?)?.toDouble(),
      totalPieces: (json["total_pieces"] as num?)?.toDouble(),
      totalTonage: (json["total_ton"] as num?)?.toDouble(),
      productDetails: json["product_details"] == null
          ? []
          : List<ProductDetailProductDetail>.from(json["product_details"]
              .map((x) => ProductDetailProductDetail.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "product_name": productName,
        "total_quantity": totalQuantity,
        "product_details": productDetails.map((x) => x.toJson()).toList(),
      };
}

class ProductDetailProductDetail {
  ProductDetailProductDetail( {
    this.productTypeId,
    this.typeName,
    this.quantity,
    this.rate,
    this.pieces, this.tonnage,
  });

  final int? productTypeId;
  final String? typeName;
  final num? quantity;
  final num? rate;
  final num? pieces;
  final num? tonnage;
  
  

  factory ProductDetailProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetailProductDetail(
      productTypeId: json["product_type_id"],
      typeName: json["type_name"],
       pieces: json["pieces"],
        tonnage: json["tonnage"],
      quantity: (json["quantity"] as num?)?.toDouble(),
      rate: (json["rate"] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        "product_type_id": productTypeId,
        "type_name": typeName,
        "quantity": quantity,
        "rate": rate,
      };
}

class StockDetail {
  StockDetail({
    this.type,
    this.quantity,
    this.brand,
  });

  final String? type;
  final num? quantity;
  final String? brand;

  factory StockDetail.fromJson(Map<String, dynamic> json) {
    return StockDetail(
      type: json["type"],
      quantity: json["quantity"],
      brand: json["brand"],
    );
  }

  Map<String, dynamic> toJson() => {
        "type": type,
        "quantity": quantity,
        "brand": brand,
      };
}
