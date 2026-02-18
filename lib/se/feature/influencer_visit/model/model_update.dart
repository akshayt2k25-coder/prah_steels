import '../../create_order/model/model_createorder.dart';

class LeadStatusFollowup {
  String? status;
  String? followUpDate;
  String? followUpReason;

  LeadStatusFollowup({
    this.status,
    this.followUpDate,
    this.followUpReason,
  });

  factory LeadStatusFollowup.fromJson(Map<String, dynamic> json) {
    return LeadStatusFollowup(
      status: json['status'],
      followUpDate: json['follow_up_date'],
      followUpReason: json['follow_up_reason'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'follow_up_date': followUpDate,
      'follow_up_reason': followUpReason,
    };
  }

  LeadStatusFollowup copyWith({
    String? status,
    String? followUpDate,
    String? followUpReason,
  }) {
    return LeadStatusFollowup(
      status: status ?? this.status,
      followUpDate: followUpDate ?? this.followUpDate,
      followUpReason: followUpReason ?? this.followUpReason,
    );
  }
}

class LeadStatusLost {
  String? status;
  LostDetails? lostDetails;

  LeadStatusLost({
    this.status,
    this.lostDetails,
  });

  factory LeadStatusLost.fromJson(Map<String, dynamic> json) {
    return LeadStatusLost(
      status: json['status'],
      lostDetails: json['lost_details'] != null
          ? LostDetails.fromJson(json['lost_details'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'lost_details': lostDetails?.toJson(),
    };
  }

  LeadStatusLost copyWith({
    String? status,
    LostDetails? lostDetails,
  }) {
    return LeadStatusLost(
      status: status ?? this.status,
      lostDetails: lostDetails ?? this.lostDetails,
    );
  }
}

class LostDetails {
  num? lostVolume;
  String? lostToCompetitor;
  String? otherCompetitor;
  String? reasonForLost;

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

  Map<String, dynamic> toJson() {
    return {
      'lost_volume': lostVolume,
      'lost_to_competitor': lostToCompetitor,
      'competitor_name': otherCompetitor,
      'reason_for_lost': reasonForLost,
    };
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
}

class LeadStatusWon {
  String? status;
  num? wonVolume;
  OrderDetails? orderDetails;
  LeadStatusWon({this.status, required this.wonVolume, this.orderDetails});
  factory LeadStatusWon.fromJson(Map<String, dynamic> json) {
    return LeadStatusWon(
      status: json['status'],
      wonVolume: json["won_volume"],
      orderDetails: json['order_details'] != null
          ? OrderDetails.fromJson(json['order_details'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'won_volume': wonVolume,
        'order_details': orderDetails?.toJson(),
      };

  LeadStatusWon copyWith({
    num? wonvolume,
    String? status,
    OrderDetails? orderDetails,
  }) {
    return LeadStatusWon(
      wonVolume: wonVolume ?? this.wonVolume,
      status: status ?? this.status,
      orderDetails: orderDetails ?? this.orderDetails,
    );
  }
}

class OrderDetails {
  int? dealerId;
  String? dealercode;
  String? dealername;
  int? paymentTermsId;
  String? paymentterms;
  String? creditDays;
  List<String>? attachment;
  num? totalAmount;
  List<OrderItem>? orderItems;

  OrderDetails({
    this.dealerId,
    this.dealercode,
    this.dealername,
    this.paymentTermsId,
    this.paymentterms,
    this.creditDays,
    this.attachment,
    this.totalAmount,
    this.orderItems,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      dealerId: json['dealer_id'],
      paymentTermsId: json['payment_terms_id'],
      creditDays: json['credit_days'],
      attachment: (json["attachment"] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      totalAmount: json['total_amount'],
      orderItems: (json['order_items'] as List<dynamic>?)
          ?.map((e) => OrderItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'dealer_id': dealerId,
        'payment_terms_id': paymentTermsId,
        'credit_days': creditDays,
        'attachment': attachment,
        'total_amount': totalAmount,
        'order_items': orderItems?.map((e) => e.toJson()).toList(),
      };

  OrderDetails copyWith({
    int? dealerId,
    int? paymentTermsId,
    String? creditDays,
    List<String>? attachment,
    num? totalAmount,
    List<OrderItem>? orderItems,
  }) {
    return OrderDetails(
      dealerId: dealerId ?? this.dealerId,
      dealername: dealername ?? this.dealername,
      dealercode: dealercode ?? this.dealercode,
      paymentTermsId: paymentTermsId ?? this.paymentTermsId,
      paymentterms: paymentterms ?? this.paymentterms,
      creditDays: creditDays ?? this.creditDays,
      attachment: attachment ?? this.attachment,
      totalAmount: totalAmount ?? this.totalAmount,
      orderItems: orderItems ?? this.orderItems,
    );
  }
}
