class ModelExcelexportInfluencervisit {
  ModelExcelexportInfluencervisit({
    this.sNo,
    this.influencerName,
    this.phone,
    this.place,
    this.influencerType,
    this.visitType,
    this.purpose,
    this.district,
    this.leadType,
    this.currentProject,
    this.upcomingProject,
    this.steelUsed,
    this.totalDealVolume,
    this.status,
    this.followUpDate,
    this.followUpReason,
    this.lostVolume,
    this.lostToCompetitor,
    this.reasonForLost,
    this.dealerWon,
    this.paymentTerms,
    this.creditDays,
    this.orderTotalAmount,
    this.productDetails,
    this.createdBy,
    this.createdAt,
  });

  final int? sNo;
  final String? influencerName;
  final String? phone;
  final String? place;
  final String? influencerType;
  final String? visitType;
  final String? purpose;
  final String? district;
  final String? leadType;
  final String? currentProject;
  final String? upcomingProject;
  final String? steelUsed;
  final String? totalDealVolume;
  final String? status;
  final String? followUpDate;
  final String? followUpReason;
  final String? lostVolume;
  final String? lostToCompetitor;
  final String? reasonForLost;
  final String? dealerWon;
  final String? paymentTerms;
  final String? creditDays;
  final dynamic orderTotalAmount;
  final String? productDetails;
  final String? createdBy;
  final DateTime? createdAt;

  ModelExcelexportInfluencervisit copyWith({
    int? sNo,
    String? influencerName,
    String? phone,
    String? place,
    String? influencerType,
    String? visitType,
    String? purpose,
    String? district,
    String? leadType,
    String? currentProject,
    String? upcomingProject,
    String? steelUsed,
    String? totalDealVolume,
    String? status,
    String? followUpDate,
    String? followUpReason,
    String? lostVolume,
    String? lostToCompetitor,
    String? reasonForLost,
    String? dealerWon,
    String? paymentTerms,
    String? creditDays,
    dynamic orderTotalAmount,
    String? productDetails,
    String? createdBy,
    DateTime? createdAt,
  }) {
    return ModelExcelexportInfluencervisit(
      sNo: sNo ?? this.sNo,
      influencerName: influencerName ?? this.influencerName,
      phone: phone ?? this.phone,
      place: place ?? this.place,
      influencerType: influencerType ?? this.influencerType,
      visitType: visitType ?? this.visitType,
      purpose: purpose ?? this.purpose,
      district: district ?? this.district,
      leadType: leadType ?? this.leadType,
      currentProject: currentProject ?? this.currentProject,
      upcomingProject: upcomingProject ?? this.upcomingProject,
      steelUsed: steelUsed ?? this.steelUsed,
      totalDealVolume: totalDealVolume ?? this.totalDealVolume,
      status: status ?? this.status,
      followUpDate: followUpDate ?? this.followUpDate,
      followUpReason: followUpReason ?? this.followUpReason,
      lostVolume: lostVolume ?? this.lostVolume,
      lostToCompetitor: lostToCompetitor ?? this.lostToCompetitor,
      reasonForLost: reasonForLost ?? this.reasonForLost,
      dealerWon: dealerWon ?? this.dealerWon,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      creditDays: creditDays ?? this.creditDays,
      orderTotalAmount: orderTotalAmount ?? this.orderTotalAmount,
      productDetails: productDetails ?? this.productDetails,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory ModelExcelexportInfluencervisit.fromJson(Map<String, dynamic> json) {
    return ModelExcelexportInfluencervisit(
      sNo: json["S.No"] ?? "Nil",
      influencerName: json["Influencer Name"] ?? "Nil",
      phone: json["Phone"] ?? "Nil",
      place: json["Place"] ?? "Nil",
      influencerType: json["Influencer Type"] ?? "Nil",
      visitType: json["Visit Type"] ?? "Nil",
      purpose: json["Purpose"] ?? "Nil",
      district: json["District"] ?? "Nil",
      leadType: json["Lead Type"] ?? "Nil",
      currentProject: json["Current Project"] ?? "Nil",
      upcomingProject: json["Upcoming Project"] ?? "Nil",
      steelUsed: json["Steel Used"] ?? "Nil",
      totalDealVolume: json["Total Deal Volume"] ?? "Nil",
      status: json["Status"] ?? "Nil",
      followUpDate: json["Follow Up Date"] ?? "Nil",
      followUpReason: json["Follow Up Reason"] ?? "Nil",
      lostVolume: json["Lost Volume"] ?? "Nil",
      lostToCompetitor: json["Lost To Competitor"] ?? "Nil",
      reasonForLost: json["Reason For Lost"] ?? "Nil",
      dealerWon: json["Dealer (Won)"] ?? "Nil",
      paymentTerms: json["Payment Terms"] ?? "Nil",
      creditDays: json["Credit Days"] ?? "Nil",
      orderTotalAmount: json["Order Total Amount"] ?? "Nil",
      productDetails: json["Product Details"] ?? "Nil",
      createdBy: json["Created By"] ?? "Nil",
      createdAt: DateTime.tryParse(json["Created At"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "S.No": sNo,
        "Influencer Name": influencerName,
        "Phone": phone,
        "Place": place,
        "Influencer Type": influencerType,
        "Visit Type": visitType,
        "Purpose": purpose,
        "District": district,
        "Lead Type": leadType,
        "Current Project": currentProject,
        "Upcoming Project": upcomingProject,
        "Steel Used": steelUsed,
        "Total Deal Volume": totalDealVolume,
        "Status": status,
        "Follow Up Date": followUpDate,
        "Follow Up Reason": followUpReason,
        "Lost Volume": lostVolume,
        "Lost To Competitor": lostToCompetitor,
        "Reason For Lost": reasonForLost,
        "Dealer (Won)": dealerWon,
        "Payment Terms": paymentTerms,
        "Credit Days": creditDays,
        "Order Total Amount": orderTotalAmount,
        "Product Details": productDetails,
        "Created By": createdBy,
        "Created At": createdAt?.toIso8601String(),
      };

  @override
  String toString() {
    return "$sNo, $influencerName, $phone, $place, $influencerType, $visitType, $purpose, $district, $leadType, $currentProject, $upcomingProject, $steelUsed, $totalDealVolume, $status, $followUpDate, $followUpReason, $lostVolume, $lostToCompetitor, $reasonForLost, $dealerWon, $paymentTerms, $creditDays, $orderTotalAmount, $productDetails, $createdBy, $createdAt, ";
  }
}
