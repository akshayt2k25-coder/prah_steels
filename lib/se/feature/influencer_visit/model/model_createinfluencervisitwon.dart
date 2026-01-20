import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';

class ModelCreateInfluencerVisitWon {
  ModelCreateInfluencerVisitWon({
    this.influencerName,
    this.phone,
    this.place,
    this.influencerType,
    this.visitType,
    this.purpose,
    this.districtId,
    this.districtName,
    this.leadType,
    this.wonVolume,
    this.currentProject,
    this.upcomingProject,
    List<String>? steelUsed,
    this.otherSteels,
    this.totalDealVolume,
    this.status,
    this.dealerName,
    this.dealerCode,
    this.productName,
    this.attachment,
    this.orderDetails,
  }) : steelUsed = steelUsed ?? [];

  final String? influencerName;
  final String? phone;
  final String? place;
  final String? influencerType;
  final String? visitType;
  final String? purpose;
  final num? wonVolume;
  final int? districtId;
  final String? districtName;
  final String? currentProject;
  final String? leadType;
  final String? totalDealVolume;
  final String? upcomingProject;
  final List<String> steelUsed;
  final String? otherSteels;
  final String? status;
  final String? dealerName;
  final String? dealerCode;
  final String? productName;
  final List<String>? attachment;
  final CreateInfluencerVisitOrderDetails? orderDetails;

  ModelCreateInfluencerVisitWon copyWith({
    String? influencerName,
    String? phone,
    String? place,
    String? influencerType,
    String? visitType,
    String? purpose,
    int? districtId,
    String? districtName,
    String? leadType,
    num? wonVolume,
    String? currentProject,
    String? upComingProject,
    List<String>? steelUsed,
    String? otherSteels,
    String? totalDealVolume,
    String? status,
    List<String>? attachment,
    CreateInfluencerVisitOrderDetails? orderDetails,
  }) {
    return ModelCreateInfluencerVisitWon(
      influencerName: influencerName ?? this.influencerName,
      phone: phone ?? this.phone,
      place: place ?? this.place,
      influencerType: influencerType ?? this.influencerType,
      visitType: visitType ?? this.visitType,
      purpose: purpose ?? this.purpose,
      districtId: districtId ?? this.districtId,
      districtName: districtName ?? this.districtName,
      leadType: leadType ?? this.leadType,
      currentProject: currentProject ?? this.currentProject,
      upcomingProject: upComingProject ?? this.upcomingProject,
      totalDealVolume: totalDealVolume ?? this.totalDealVolume,
      wonVolume: wonVolume ?? this.wonVolume,
      steelUsed: steelUsed ?? this.steelUsed,
      otherSteels: otherSteels ?? this.otherSteels,
      status: status ?? this.status,
      attachment: attachment ?? this.attachment,
      orderDetails: orderDetails ?? this.orderDetails,
    );
  }

  factory ModelCreateInfluencerVisitWon.fromJson(Map<String, dynamic> json) {
    return ModelCreateInfluencerVisitWon(
      influencerName: json["influencer_name"],
      phone: json["phone"],
      place: json["place"],
      productName: json["product_name"],
      influencerType: json["influencer_type"],
      visitType: json["visit_type"],
      wonVolume: json["won_volume"],
      purpose: json["purpose"],
      districtId: json["district_id"],
      leadType: json["lead_type"],
      currentProject: json["current_project"],
      upcomingProject: json["upcoming_project"],
      totalDealVolume: json["total_deal_volume"],
      steelUsed: json["steel_used"] == null
          ? []
          : List<String>.from(json["steel_used"].map((x) => x)),
      otherSteels: json["other_steels"],
      status: json["status"],
      attachment: (json["attachment"] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      orderDetails: json["order_details"] == null
          ? null
          : CreateInfluencerVisitOrderDetails.fromJson(json["order_details"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "influencer_name": influencerName,
        "phone": phone,
        "place": place,
        "influencer_type": influencerType,
        "visit_type": visitType,
        "purpose": purpose,
        "district_id": districtId,
        "lead_type": leadType,
        "won_volume": wonVolume,
        "upcoming_project": upcomingProject,
        "current_project": currentProject,
        "total_deal_volume": totalDealVolume,
        "steel_used": steelUsed.map((x) => x).toList(),
        "other_steels": otherSteels,
        "status": status,
        "attachment": attachment,
        "order_details": orderDetails?.toJson(),
      };
}

class CreateInfluencerVisitOrderDetails {
  CreateInfluencerVisitOrderDetails({
    this.dealerId,
    this.dealerFlagOrder,
    this.paymentTermsId,
    this.creditDays,
    this.totalAmount,
    List<OrderItem>? orderItems,
  }) : orderItems = orderItems ?? [];

  final int? dealerId;
  final String? dealerFlagOrder;
  final int? paymentTermsId;
  final String? creditDays;
  final num? totalAmount;
  final List<OrderItem> orderItems;

  CreateInfluencerVisitOrderDetails copyWith({
    int? dealerId,
    String? dealerFlagOrder,
    int? paymentTermsId,
    String? creditDays,
    num? totalAmount,
    List<OrderItem>? orderItems,
  }) {
    return CreateInfluencerVisitOrderDetails(
      dealerId: dealerId ?? this.dealerId,
      dealerFlagOrder: dealerFlagOrder ?? this.dealerFlagOrder,
      paymentTermsId: paymentTermsId ?? this.paymentTermsId,
      creditDays: creditDays ?? this.creditDays,
      totalAmount: totalAmount ?? this.totalAmount,
      orderItems: orderItems ?? this.orderItems,
    );
  }

  factory CreateInfluencerVisitOrderDetails.fromJson(
      Map<String, dynamic> json) {
    return CreateInfluencerVisitOrderDetails(
      dealerId: json["dealer_id"],
      dealerFlagOrder: json["dealer_flag_order"],
      paymentTermsId: json["payment_terms_id"],
      creditDays: json["credit_days"],
      totalAmount: json["total_amount"],
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"].map((x) => OrderItem.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "dealer_id": dealerId,
        "dealer_flag_order": dealerFlagOrder,
        "payment_terms_id": paymentTermsId,
        "credit_days": creditDays,
        "total_amount": totalAmount,
        "order_items": orderItems.map((x) => x.toJson()).toList(),
      };
}
