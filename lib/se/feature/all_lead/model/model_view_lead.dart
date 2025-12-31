class Modelviewlead {
  final int? id;
  final CustomerType? customerType;
  final String? customerName;
  final String? city;
  final String? location;
  final String? phone;
  final String? address;
  final District? district;
  final TripRoute? tripRoute;
  final String? typeOfVisit;
  final String? constructionType;
  final String? constructiontypename;
  final String? stageOfConstruction;
  final DateTime? followUpDate;
  final String? leadScore;
  final String? leadSource;
  final String? sourceName;
  final num? totalQuantity;
  final num? totalVolume;
  final num? wonVolume;
  final num? lostV;
  final num? totalDealVolume;
  final num? currentDealVolume;
  final String? previousBrand;
  final String? brandName;
  final num? previousBrandQuantity;
  final String? customerMeet;
  final String? ringTest;
  final String? furtherRequirement;
  final num? furtherVolume;
  final num? lostVolume;
  final String? lostToCompetitor;
  final String? othercompetitor;
  final String? reasonForLost;
  final String? status;
  final int? createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<FollowUp>? followUps;
  final PaymentTerms? paymentTerms;
  final String? creditdays;
  final Dealer? dealers;
  final List<Order>? order;
  final List<String>? attachment;

  Modelviewlead({
    this.id,
    this.customerType,
    this.customerName,
    this.city,
    this.location,
    this.phone,
    this.address,
    this.district,
    this.tripRoute,
    this.typeOfVisit,
    this.constructionType,
    this.constructiontypename,
    this.stageOfConstruction,
    this.followUpDate,
    this.leadScore,
    this.leadSource,
    this.sourceName,
    this.totalQuantity,
    this.totalVolume,
    this.wonVolume,
    this.lostV,
    this.totalDealVolume,
    this.currentDealVolume,
    this.previousBrand,
    this.brandName,
    this.previousBrandQuantity,
    this.customerMeet,
    this.ringTest,
    this.furtherRequirement,
    this.furtherVolume,
    this.lostVolume,
    this.lostToCompetitor,
    this.othercompetitor,
    this.reasonForLost,
    this.status,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.followUps,
    this.paymentTerms,
    this.creditdays,
    this.dealers,
    this.order,
    this.attachment,
  });

  factory Modelviewlead.fromJson(Map<String, dynamic> json) {
    return Modelviewlead(
      id: json["id"],
      customerType: json["customer_type"] == null
          ? null
          : CustomerType.fromJson(json["customer_type"]),
      customerName: json["customer_name"],
      city: json["city"],
      location: json["location"],
      phone: json["phone"],
      address: json["address"],
      district:
          json["district"] == null ? null : District.fromJson(json["district"]),
      tripRoute: json["trip_route"] == null
          ? null
          : TripRoute.fromJson(json["trip_route"]),
      typeOfVisit: json["type_of_visit"],
      constructionType: json["construction_type"],
      constructiontypename: json["construction_type_name"],
      stageOfConstruction: json["stage_of_construction"],
      followUpDate: DateTime.tryParse(json["follow_up_date"] ?? ""),
      leadScore: json["lead_score"],
      leadSource: json["lead_source"],
      sourceName: json["source_name"],
      totalQuantity: json["total_quantity"],
      totalVolume: json["total_volume"],
      currentDealVolume: json['current_deal_volume'],
      wonVolume: json['won_volume'],
      lostV: json['lost_v'],
      totalDealVolume: json['total_deal_volume'],
      previousBrand: json['previous_brand'],
      brandName: json['brand_name'],
      previousBrandQuantity: json['previous_brand_quantity'],
      customerMeet: json['customer_meet'],
      ringTest: json['ring_test'],
      furtherRequirement: json['further_requirement'],
      furtherVolume: json['further_volume'],
      lostVolume: json["lost_volume"],
      lostToCompetitor: json["lost_to_competitor"],
      othercompetitor: json["competitor_name"],
      reasonForLost: json["reason_for_lost"],
      status: json["status"],
      createdBy: json["created_by"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      followUps: json["follow_ups"] == null
          ? null
          : List<FollowUp>.from(
              json["follow_ups"].map((x) => FollowUp.fromJson(x))),
      paymentTerms: json['payment_terms'] != null
          ? PaymentTerms.fromJson(json['payment_terms'])
          : null,
      creditdays: json["credit_days"],
      dealers:
          json['dealers'] != null ? Dealer.fromJson(json['dealers']) : null,
      order: (json['orders'] as List?)
          ?.map((detail) => Order.fromJson(detail))
          .toList(),
      attachment: (json["attachment"] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  Modelviewlead copyWith({
    int? id,
    CustomerType? customerType,
    String? customerName,
    String? city,
    String? location,
    String? phone,
    String? address,
    District? district,
    TripRoute? tripRoute,
    String? typeOfVisit,
    String? constructionType,
    String? constructiontypename,
    String? stageOfConstruction,
    DateTime? followUpDate,
    String? leadScore,
    String? leadSource,
    String? sourceName,
    String? dealerName,
    num? totalQuantity,
    num? totalDealVolume,
    num? currentDealVolume,
    num? wonVolume,
    num? lostV,
    String? previousBrand,
    String? brandName,
    num? previousBrandQuantity,
    String? customerMeet,
    String? ringTest,
    String? furtherRequirement,
    num? furtherVolume,
    num? lostVolume,
    String? lostToCompetitor,
    String? othercompetitor,
    String? reasonForLost,
    String? status,
    int? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<FollowUp>? followUps,
    PaymentTerms? paymentTerms,
    String? creditdays,
    Dealer? dealers,
    List<Order>? order,
    List<String>? attachment,
  }) {
    return Modelviewlead(
        id: id ?? this.id,
        customerType: customerType ?? this.customerType,
        customerName: customerName ?? this.customerName,
        city: city ?? this.city,
        location: location ?? this.location,
        phone: phone ?? this.phone,
        address: address ?? this.address,
        district: district ?? this.district,
        tripRoute: tripRoute ?? this.tripRoute,
        typeOfVisit: typeOfVisit ?? this.typeOfVisit,
        constructionType: constructionType ?? this.constructionType,
        stageOfConstruction: stageOfConstruction ?? this.stageOfConstruction,
        constructiontypename: constructiontypename ?? this.constructiontypename,
        followUpDate: followUpDate ?? this.followUpDate,
        leadScore: leadScore ?? this.leadScore,
        leadSource: leadSource ?? this.leadSource,
        sourceName: sourceName ?? this.sourceName,
        totalVolume: totalVolume ?? this.totalVolume,
        totalQuantity: totalQuantity ?? this.totalQuantity,
        wonVolume: wonVolume ?? this.wonVolume,
        totalDealVolume: totalDealVolume ?? this.totalDealVolume,
        currentDealVolume: currentDealVolume ?? this.currentDealVolume,
        previousBrand: previousBrand ?? this.previousBrand,
        brandName: brandName ?? this.brandName,
        previousBrandQuantity:
            previousBrandQuantity ?? this.previousBrandQuantity,
        customerMeet: customerMeet ?? this.customerMeet,
        ringTest: ringTest ?? this.ringTest,
        furtherRequirement: furtherRequirement ?? this.furtherRequirement,
        furtherVolume: furtherVolume ?? this.furtherVolume,
        lostVolume: lostVolume ?? this.lostVolume,
        lostToCompetitor: lostToCompetitor ?? this.lostToCompetitor,
        othercompetitor: othercompetitor ?? this.othercompetitor,
        reasonForLost: reasonForLost ?? this.reasonForLost,
        status: status ?? this.status,
        createdBy: createdBy ?? this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: createdAt ?? this.updatedAt,
        followUps: followUps ?? this.followUps,
        paymentTerms: paymentTerms ?? this.paymentTerms,
        creditdays: creditdays ?? this.creditdays,
        dealers: dealers ?? this.dealers,
        order: order ?? this.order,
        attachment: attachment ?? this.attachment);
  }
}

class Order {
  final int? id;
  final num? totalAmount;
  final String? status;
  final DateTime? billingDate;
  final String? creditdays;
  final List<String>? aashiyanaattchment;
  final List<String>? advanceattachment;
  final List<OrderItem>? orderItems;

  Order({
    this.id,
    this.totalAmount,
    this.status,
    this.billingDate,
    this.creditdays,
    this.aashiyanaattchment,
    this.advanceattachment,
    this.orderItems,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      totalAmount: (json['total_amount'] as num?)?.toDouble(),
      status: json['status'],
      billingDate: json['billing_date'] != null
          ? DateTime.tryParse(json['billing_date'])
          : null,
      creditdays: json['credit_days'],
      orderItems: (json['order_items'] as List?)
          ?.map((item) => OrderItem.fromJson(item))
          .toList(),
    );
  }

  Order copyWith({
    int? id,
    num? totalAmount,
    String? status,
    DateTime? billingDate,
    String? creditdays,
    List<OrderItem>? orderItems,
  }) {
    return Order(
      id: id ?? this.id,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      billingDate: billingDate ?? this.billingDate,
      creditdays: creditdays ?? this.creditdays,
      orderItems: orderItems ?? this.orderItems,
    );
  }
}

class OrderItem {
  final int? id;
  final int? productId;
  final String? productName;
  final String? productCode;
  final num? totalQuantity;
  final List<ProductDetailRead>? productDetails;
  final num? totalPieces;
  final num? totalTon;
  
  OrderItem( 
      {this.id,
      this.productId,
      this.productName,
      this.productCode,
      this.totalQuantity,
      

      this.productDetails,
      this.totalPieces, this.totalTon,});

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      productId: json['product_id'],
      productName: json['product_name'] ?? "",
      productCode: json['product_code'] ?? "",
      totalQuantity: json['total_quantity'],
      totalPieces: (json['total_pieces'] as num?)?.toDouble() ?? 0,
      totalTon: (json['total_ton'] as num?)?.toDouble() ?? 0,
      productDetails: (json['product_details'] as List?)
          ?.map((detail) => ProductDetailRead.fromJson(detail))
          .toList(),
    );
  }

  OrderItem copyWith({
    int? id,
    int? productId,
    String? productName,
    num? totalQuantity,
    List<ProductDetailRead>? productDetails,
  }) {
    return OrderItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      productDetails: productDetails ?? this.productDetails,
    );
  }
}

class ProductDetailRead {
  final int? productTypeId;
  final String? typeName;
  final num? quantity;
  final num? rate;
  final num? pieces;
  final num? tonnage;
  ProductDetailRead(
      {this.productTypeId,
      this.typeName,
      this.quantity,
      this.rate,
      this.pieces,
      this.tonnage});

  factory ProductDetailRead.fromJson(Map<String, dynamic> json) {
    return ProductDetailRead(
        productTypeId: json['product_type_id'],
        typeName: json['type_name'],
        quantity: json['quantity'],
        rate: json['rate'],
        pieces: json["pieces"],
        tonnage: json["tonnage"]);
  }

  ProductDetailRead copyWith(
      {int? productTypeId,
      String? typeName,
      num? quantity,
      num? rate,
      num? count,
      num? totalAmount,
      num? tonnage,
      num? pieces,
      String? quantityType}) {
    return ProductDetailRead(
        productTypeId: productTypeId ?? this.productTypeId,
        typeName: typeName ?? this.typeName,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        tonnage: tonnage ?? this.tonnage,
        pieces: pieces ?? this.pieces);
  }
}

class CustomerType {
  final int? id;
  final String? name;

  CustomerType({this.id, this.name});

  factory CustomerType.fromJson(Map<String, dynamic> json) {
    return CustomerType(
      id: json["id"],
      name: json["name"],
    );
  }

  CustomerType copyWith({
    int? id,
    String? name,
  }) {
    return CustomerType(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}

class District {
  final int? id;
  final String? name;

  District({this.id, this.name});
  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class FollowUp {
  final int? id;
  final DateTime? followUpDate;
  final String? followUpReason;

  FollowUp({this.id, this.followUpDate, this.followUpReason});

  factory FollowUp.fromJson(Map<String, dynamic> json) {
    return FollowUp(
      id: json["id"],
      followUpDate: DateTime.tryParse(json["follow_up_date"] ?? ""),
      followUpReason: json["follow_up_reason"],
    );
  }

  FollowUp copyWith({
    int? id,
    DateTime? followUpDate,
    String? followUpReason,
  }) {
    return FollowUp(
      id: id ?? this.id,
      followUpDate: followUpDate ?? this.followUpDate,
      followUpReason: followUpReason ?? this.followUpReason,
    );
  }
}

class TripRoute {
  final int? id;
  final String? routeName;
  final dynamic locationName;

  TripRoute({this.id, this.routeName, this.locationName});

  factory TripRoute.fromJson(Map<String, dynamic> json) {
    return TripRoute(
      id: json["id"],
      routeName: json["route_name"],
      locationName: json["location_name"],
    );
  }

  TripRoute copyWith({
    int? id,
    String? routeName,
    dynamic locationName,
  }) {
    return TripRoute(
      id: id ?? this.id,
      routeName: routeName ?? this.routeName,
      locationName: locationName ?? this.locationName,
    );
  }
}

class PaymentTerms {
  final int id;
  final String name;

  PaymentTerms({required this.id, required this.name});

  factory PaymentTerms.fromJson(Map<String, dynamic> json) {
    return PaymentTerms(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }

  PaymentTerms copyWith({
    int? id,
    String? name,
  }) {
    return PaymentTerms(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}

class Dealer {
  final int id;
  final String name;

  Dealer({required this.id, required this.name});

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }

  Dealer copyWith({
    int? id,
    String? name,
  }) {
    return Dealer(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}
