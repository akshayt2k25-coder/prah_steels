class ModelLeadUpdate {
  final String? status;
  final String? typeOfVisit;
  final String? constructionType;
  final String? constructiontypename;
  final String? stageOfConstruction;
  final String? leadScore;
  final String? leadSource;
  final int? dealerid;
  final String? dealerName;
 
  final String? sourceName;
  final num? totalDealVolume;
  final num? curentdealvolume;
  final num? volume;
  final num? totalQuantity;
  final String? followUpDate;
  final String? followReason;
  final List<String>? attachment;
  final String? paymentType;
  final String? paymentDays;
  final OrderDetails? orderDetails;
  final LostDetails? lostDetails;
  final String? previousBrand;
  final String? brandName;
  final num? previousBrandQuantity;
  final String? customerMeet;
  final String? ringTest;
  final String? furtherRequirement;
  final num? furtherVolume;

  ModelLeadUpdate({
    this.status,
    this.typeOfVisit,
    this.constructionType,
    this.stageOfConstruction,
    this.constructiontypename,
    this.leadScore,
    this.leadSource,
    this.dealerid,
    this.dealerName,
    this.sourceName,
    this.totalDealVolume,
    this.curentdealvolume,
    this.volume,
  
    this.totalQuantity,
    this.followUpDate,
    this.followReason,
    this.attachment,
    this.orderDetails,
    this.lostDetails,
    this.previousBrand = "",
    this.brandName = "",
    this.previousBrandQuantity = 0.0,
    this.customerMeet = "",
    this.paymentType,
    this.paymentDays,
    this.ringTest = "",
    this.furtherRequirement = "",
    this.furtherVolume = 0.0,
  });

  factory ModelLeadUpdate.fromJson(Map<String, dynamic> json) {
    return ModelLeadUpdate(
      status: json['status'],
      typeOfVisit: json['type_of_visit'],
      constructionType: json['construction_type'],
      constructiontypename: json['construction_type_name'],
      stageOfConstruction: json['stage_of_construction'],
      leadScore: json['lead_score'],
      leadSource: json['lead_source'],
      dealerid: json['dealer_id'],
      dealerName: json['dealer_name'],
      sourceName: json['source_name'],
      totalDealVolume: json['total_volume'],
      curentdealvolume: json['curentdealvolume'],
      volume: json['volume'],
      totalQuantity: json['total_quantity'],
      followUpDate: json['follow_up_date'],
      followReason: json['follow_up_reason'],
      attachment: (json["attachment"] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      orderDetails: json['order_details'] != null
          ? OrderDetails.fromJson(json['order_details'])
          : null,
      lostDetails: json['lost_details'] != null
          ? LostDetails.fromJson(json['lost_details'])
          : null,
      previousBrand: json['previous_brand'] ?? "",
      brandName: json['brand_name'] ?? "",
      previousBrandQuantity: json['previous_brand_quantity'] ?? 0.0,
      customerMeet: json['customer_meet'] ?? "",
      ringTest: json['ring_test'] ?? "",
      furtherRequirement: json['further_requirement'] ?? "",
      furtherVolume: json['further_volume'] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'type_of_visit': typeOfVisit,
      'construction_type': constructionType,
      'construction_type_name': constructiontypename,
      'stage_of_construction': stageOfConstruction,
      'lead_score': leadScore,
      'lead_source': leadSource,
      'dealer_id': dealerid,
      'source_name': sourceName,
      'total_volume': totalDealVolume,
      'curentdealvolume': curentdealvolume,
      'volume': volume,
      'total_quantity': totalQuantity,
      'follow_up_date': followUpDate,
      'follow_up_reason': followReason,
      "attachment": attachment,
      'order_details': orderDetails?.toJson(),
      'lost_details': lostDetails?.toJson(),
      "previous_brand": previousBrand,
      "brand_name": brandName,
      "previous_brand_quantity": previousBrandQuantity,
      "customer_meet": customerMeet,
      "ring_test": ringTest,
      "further_requirement": furtherRequirement,
      "further_volume": furtherVolume,
    };
  }

  ModelLeadUpdate copyWith({
    String? status,
    String? typeOfVisit,
    String? constructionType,
    String? constructiontypename,
    String? stageOfConstruction,
    String? leadScore,
    String? leadSource,
    int? dealerid,
    String? sourceName,
    num? totalDealVolume,
    num? curentdealvolume,
    num? volume,
    num? totalQuantity,
    String? followUpDate,
    String? followReason,
    List<String>? attachment,
    OrderDetails? orderDetails,
    LostDetails? lostDetails,
    String? previousBrand,
    String? brandName,
    num? previousBrandQuantity,
    String? customerMeet,
    String? ringTest,
    String? furtherRequirement,
    num? furtherVolume,
  }) {
    return ModelLeadUpdate(
      status: status ?? this.status,
      typeOfVisit: typeOfVisit ?? this.typeOfVisit,
      constructionType: constructionType ?? this.constructionType,
      constructiontypename: constructiontypename ?? this.constructiontypename,
      stageOfConstruction: stageOfConstruction ?? this.stageOfConstruction,
      leadScore: leadScore ?? this.leadScore,
      leadSource: leadSource ?? this.leadSource,
      dealerid: dealerid ?? this.dealerid,
      sourceName: sourceName ?? this.sourceName,
      totalDealVolume: totalDealVolume ?? this.totalDealVolume,
      curentdealvolume: curentdealvolume ?? this.curentdealvolume,
      volume: volume ?? this.volume,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      followUpDate: followUpDate ?? this.followUpDate,
      followReason: followReason ?? this.followReason,
      attachment: attachment ?? this.attachment,
      orderDetails: orderDetails ?? this.orderDetails,
      lostDetails: lostDetails ?? this.lostDetails,
      previousBrand: previousBrand ?? this.previousBrand,
      brandName: brandName ?? this.brandName,
      previousBrandQuantity:
          previousBrandQuantity ?? this.previousBrandQuantity,
      customerMeet: customerMeet ?? this.customerMeet,
      ringTest: ringTest ?? this.ringTest,
      furtherRequirement: furtherRequirement ?? this.furtherRequirement,
      furtherVolume: furtherVolume ?? this.furtherVolume,
    );
  }
}

class OrderDetails {
  final int? customerTypeId;
  final int? dealerId;
  final String? dealerFlagOrder;
  final int? paymentTermsId;
  final String? creditdays;
  final num? totalAmount;
  final String? source;
  final List<OrderItemLead>? orderItems;

  OrderDetails({
    this.customerTypeId,
    this.dealerId,
    this.source,
    this.dealerFlagOrder,
    this.paymentTermsId,
    this.creditdays,
    this.totalAmount,
    this.orderItems,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      customerTypeId: json['customer_type_id'],
      dealerId: json['dealer_id'],
      dealerFlagOrder: json['dealer_flag_order'],
      paymentTermsId: json['payment_terms_id'],
      creditdays: json['credit_days'],
      totalAmount: json['total_amount'],
      source: json['source'],
      orderItems: (json['order_items'] as List?)
          ?.map((e) => OrderItemLead.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_type_id': customerTypeId,
      'dealer_id': dealerId,
      'dealer_flag_order': dealerFlagOrder,
      'payment_terms_id': paymentTermsId,
      'credit_days': creditdays,
      'source': source,
      'total_amount': totalAmount,
      'order_items': orderItems?.map((item) => item.toJson()).toList(),
    };
  }

  OrderDetails copyWith({
    int? customerTypeId,
    int? dealerId,
    String? dealerFlagOrder,
    int? paymentTermsId,
    String? creditdays,
    num? totalAmount,
    String? source,
    List<OrderItemLead>? orderItems,
  }) {
    return OrderDetails(
      source: source ?? this.source,
      customerTypeId: customerTypeId ?? this.customerTypeId,
      dealerId: dealerId ?? this.dealerId,
      dealerFlagOrder: dealerFlagOrder ?? this.dealerFlagOrder,
      paymentTermsId: paymentTermsId ?? this.paymentTermsId,
      creditdays: creditdays ?? this.creditdays,
      totalAmount: totalAmount ?? this.totalAmount,
      orderItems: orderItems ?? this.orderItems,
    );
  }
}

class OrderItemLead {
  final int? productId;
  final String? productCode;
  final String? name;
  final num? totalPieces;
  final num? totalQuantity;
  final num? balanceQuantity;
  final List<ProductDetail>? productDetails;

  OrderItemLead({
    this.productId,
    this.productCode,
    this.name,
    this.totalPieces,
    this.totalQuantity,
    this.balanceQuantity,
    this.productDetails,
  });

  factory OrderItemLead.fromJson(Map<String, dynamic> json) {
    return OrderItemLead(
      productId: json['product_id'],
      productCode: json['product_code'],
      name: json['name'],
      totalPieces: json['total_pieces'],
      totalQuantity: json['total_quantity'],
      balanceQuantity: json['balance_quantity'],
      productDetails: (json['product_details'] as List?)
          ?.map((e) => ProductDetail.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'name': name,
      'total_pieces': totalPieces,
      'total_quantity': totalQuantity,
      'balance_quantity': balanceQuantity,
      'product_details':
          productDetails?.map((detail) => detail.toJson()).toList(),
    };
  }

  OrderItemLead copyWith({
    int? productId,
    String? name,
    String? productCode,
    num? totalPieces,
    num? totalQuantity,
    num? balanceQuantity,
    List<ProductDetail>? productDetails,
  }) {
    return OrderItemLead(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      productCode: productCode ?? this.productCode,
      totalPieces: totalPieces ?? this.totalPieces,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      balanceQuantity: balanceQuantity ?? this.balanceQuantity,
      productDetails: productDetails ?? this.productDetails,
    );
  }
}

class ProductDetail {
  final int? productTypeId;
  final String? typeName;
  final num? quantity;
  final num? rate;
  final num? pieces;
  final num? tonnage;
  final num? singleTon;
  ProductDetail({
    this.productTypeId,
    this.typeName,
    this.quantity,
    this.rate,
    this.pieces,
    this.tonnage,
    this.singleTon,
  });

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
        productTypeId: json['product_type_id'],
        typeName: json['type_name'],
        quantity: json['quantity'],
        rate: json['rate'],
        pieces: json["pieces"],
        tonnage: json["tonnage"]);
  }

  factory ProductDetail.fromProductDetail(ProductDetail productDetail) {
    return ProductDetail(
        productTypeId: productDetail.productTypeId,
        typeName: productDetail.typeName,
        quantity: productDetail.quantity,
        rate: productDetail.rate,
        pieces: productDetail.pieces,
        tonnage: productDetail.tonnage);
  }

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
        productTypeId: productTypeId ?? this.productTypeId,
        typeName: typeName ?? this.typeName,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        tonnage: tonnage ?? this.tonnage,
        singleTon: tonnage ?? this.singleTon,
        pieces: pieces ?? this.pieces);
  }

  Map<String, dynamic> toJson() {
    return {
      'product_type_id': productTypeId,
      'type_name': typeName,
      'quantity': quantity,
      'rate': rate,
      "tonnage": tonnage,
      "pieces": pieces,
    };
  }

  @override
  String toString() {
    return 'ProductDetail('
        'productTypeId: $productTypeId, '
        'type_name: $typeName, '
        'quantity: $quantity, '
        'rate: $rate, '
        'tonnage: $tonnage, '
        'pieces: $pieces, '
        ')';
  }
}

class LostDetails {
  final num? lostVolume;
  final String? lostToCompetitor;
  final String? otherCompetitor;
  final String? reasonForLost;

  LostDetails({
    this.lostVolume,
    this.lostToCompetitor,
    this.otherCompetitor,
    this.reasonForLost,
  });

  factory LostDetails.fromJson(Map<String, dynamic> json) {
    return LostDetails(
      lostVolume: json['lost_volume'],
      lostToCompetitor: json['lost_to_competitor'],
      otherCompetitor: json["competitor_name"],
      reasonForLost: json['reason_for_lost'],
    );
  }

  LostDetails copyWith({
    num? lostVolume,
    String? lostToCompetitor,
    String? otherCompetitor,
    String? reasonForLost,
  }) {
    return LostDetails(
      lostVolume: lostVolume ?? this.lostVolume,
      lostToCompetitor: lostToCompetitor ?? this.lostToCompetitor,
      otherCompetitor: otherCompetitor ?? this.otherCompetitor,
      reasonForLost: reasonForLost ?? this.reasonForLost,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lost_volume': lostVolume,
      'lost_to_competitor': lostToCompetitor,
      'competitor_name': otherCompetitor,
      'reason_for_lost': reasonForLost,
    };
  }
}
