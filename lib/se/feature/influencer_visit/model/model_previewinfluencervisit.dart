import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';

class ModelViewinfluencervisit {
  ModelViewinfluencervisit({
    this.id,
    this.influencerName,
    this.phone,
    this.place,
    this.influencerType,
    this.visitType,
    this.purpose,
    this.leadType,
    this.wonVolume,
    this.district,
    this.status,
    this.createdAt,
    this.followUpDate,
    this.followUps,
    this.currentProject,
    this.upcomingProject,
    List<String>? steelUsed,
    this.otherSteels,
    this.totalDealVolume,
    this.attachment,
    this.lostVolume,
    this.lostToCompetitor,
    this.otherCompetitor,
    this.reasonForLost,
    this.order,
  }) : steelUsed = steelUsed ?? [];

  final int? id;
  final String? influencerName;
  final String? phone;
  final String? place;
  final String? influencerType;
  final String? visitType;
  final String? purpose;
  final String? leadType;
  final District? district;
  final String? status;
  final String? createdAt;
  final DateTime? followUpDate;
  final List<FollowUp>? followUps;
  final String? currentProject;
  final String? upcomingProject;
  final List<String> steelUsed;
  final String? otherSteels;
  final String? totalDealVolume;
  final List<String>? attachment;
  final num? lostVolume;
  final num? wonVolume;
  final String? lostToCompetitor;
  final String? otherCompetitor;
  final String? reasonForLost;
  final OrderData? order;

  ModelViewinfluencervisit copyWith({
    int? id,
    String? influencerName,
    String? phone,
    String? place,
    String? influencerType,
    String? visitType,
    String? purpose,
    String? leadType,
    District? district,
    String? status,
    String? createdAt,
    List<FollowUp>? followUps,
    String? currentProject,
    String? upcomingProject,
    List<String>? steelUsed,
    String? otherSteels,
    String? totalDealVolume,
    List<String>? attachment,
    num? lostVolume,
    num? wonVolume,
    String? lostToCompetitor,
    String? otherCompetitor,
    String? reasonForLost,
    OrderData? order,
  }) {
    return ModelViewinfluencervisit(
      id: id ?? this.id,
      influencerName: influencerName ?? this.influencerName,
      phone: phone ?? this.phone,
      place: place ?? this.place,
      wonVolume: wonVolume ?? this.wonVolume,
      influencerType: influencerType ?? this.influencerType,
      visitType: visitType ?? this.visitType,
      purpose: purpose ?? this.purpose,
      leadType: leadType ?? this.leadType,
      district: district ?? this.district,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      followUps: followUps ?? this.followUps,
      currentProject: currentProject ?? this.currentProject,
      upcomingProject: upcomingProject ?? this.upcomingProject,
      steelUsed: steelUsed ?? this.steelUsed,
      otherSteels: otherSteels ?? this.otherSteels,
      totalDealVolume: totalDealVolume ?? this.totalDealVolume,
      attachment: attachment ?? this.attachment,
      lostVolume: lostVolume ?? this.lostVolume,
      lostToCompetitor: lostToCompetitor ?? this.lostToCompetitor,
      otherCompetitor: otherCompetitor ?? this.otherCompetitor,
      reasonForLost: reasonForLost ?? this.reasonForLost,
      order: order ?? this.order,
    );
  }

  factory ModelViewinfluencervisit.fromJson(Map<String, dynamic> json) {
    return ModelViewinfluencervisit(
      id: json["id"],
      wonVolume: json["won_volume"],
      influencerName: json["influencer_name"],
      phone: json["phone"],
      place: json["place"],
      influencerType: json["influencer_type"],
      visitType: json["visit_type"],
      purpose: json["purpose"],
      leadType: json["lead_type"],
      district:
          json["district"] == null ? null : District.fromJson(json["district"]),
      status: json["status"],
      createdAt: json["created_at"],
      followUps: json["follow_ups"] == null
          ? null
          : List<FollowUp>.from(
              json["follow_ups"].map((x) => FollowUp.fromJson(x))),
      currentProject: json["current_project"],
      upcomingProject: json["upcoming_project"],
      steelUsed: json["steel_used"] == null
          ? []
          : List<String>.from(json["steel_used"].map((x) => x)),
      otherSteels: json["other_steels"],
      totalDealVolume: json["total_deal_volume"],
      attachment:
          (json['attachment'] as List?)?.map((e) => e.toString()).toList() ??
              [],
      lostVolume: json["lost_volume"],
      lostToCompetitor: json["lost_to_competitor"],
      otherCompetitor: json["competitor_name"],
      reasonForLost: json["reason_for_lost"],
      order: json["order"] == null ? null : OrderData.fromJson(json["order"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "influencer_name": influencerName,
        "phone": phone,
        "place": place,
        "influencer_type": influencerType,
        "visit_type": visitType,
        "purpose": purpose,
        "lead_type": leadType,
        "district": district?.toJson(),
        "status": status,
        "attachment": attachment,
        "created_at": createdAt,
        "current_project": currentProject,
        "upcoming_project": upcomingProject,
        "steel_used": steelUsed.map((x) => x).toList(),
        "other_steels": otherSteels,
        "total_deal_volume": totalDealVolume,
        "lost_volume": lostVolume,
        "lost_to_competitor": lostToCompetitor,
        "competitor_name": otherCompetitor,
        "reason_for_lost": reasonForLost,
      };
}

class OrderData {
  OrderData({
    required this.id,
    required this.totalAmount,
    required this.status,
    required this.creditdays,
    required this.dealer,
    this.pieces,
    this.totalton,
    required this.paymentTerms,
    required this.orderItems,
  });

  final int? id;
  final num? totalAmount;
  final num? totalton;
  final num? pieces;
  final String? status;
  final String? creditdays;
  final Party? dealer;
  final Party? paymentTerms;
  final List<OrderItem> orderItems;

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      id: json["id"],
      totalAmount: json["total_amount"],
      status: json["status"],
      totalton: json["total_ton"],
      pieces: json["total_pieces"],
      creditdays: json["credit_days"],
      dealer: json["dealer"] == null ? null : Party.fromJson(json["dealer"]),
      paymentTerms: json["payment_terms"] == null
          ? null
          : Party.fromJson(json["payment_terms"]),
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"].map((x) => OrderItem.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "total_amount": totalAmount,
        "status": status,
        "credit_days": creditdays,
        "dealer": dealer?.toJson(),
        "payment_terms": paymentTerms?.toJson(),
        "order_items": orderItems.map((x) => x.toJson()).toList(),
      };
}

class District {
  District({
    this.id,
    this.name,
  });

  final int? id;
  final String? name;

  District copyWith({
    int? id,
    String? name,
  }) {
    return District(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      id: json["id"],
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Party {
  Party({
    required this.id,
    required this.name,
    this.code,
  });

  final int? id;
  final String? name;
  final String? code;

  factory Party.fromJson(Map<String, dynamic> json) {
    return Party(
      id: json["id"],
      name: json["name"],
      code: json["code"],
    );
  }

  Map<String, dynamic> toJson() => {"id": id, "name": name, "code": code};
}

class FollowUp {
  int? id;
  String? followUpDate;
  String? followUpReason;

  FollowUp({this.id, this.followUpDate, this.followUpReason});

  factory FollowUp.fromJson(Map<String, dynamic> json) {
    return FollowUp(
      id: json['id'],
      followUpDate: json['follow_up_date'],
      followUpReason: json['follow_up_reason'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'follow_up_date': followUpDate,
      'follow_up_reason': followUpReason,
    };
  }
}
