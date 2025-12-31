class ModelCreateInfluencerVisitFollowup {
  ModelCreateInfluencerVisitFollowup({
    this.influencerName,
    this.phone,
    this.place,
    this.influencerType,
    this.visitType,
    this.purpose,
    this.districtId,
    this.districtName,
    this.leadType,
    this.upcomingProject,
    this.currentProject,
    List<String>? steelUsed,
    this.otherSteels,
    this.totalDealVolume,
    this.status,
    this.followUpDate,
    this.followUpReason,
  }) : steelUsed = steelUsed ?? [];

  final String? influencerName;
  final String? phone;
  final String? place;
  final String? influencerType;
  final String? visitType;
  final String? purpose;
  final int? districtId;
  final String? districtName;
  final String? leadType;
  final String? upcomingProject;
  final String? currentProject;
  final List<String> steelUsed;
  final String? otherSteels;
  final String? totalDealVolume;
  final String? status;
  final DateTime? followUpDate;
  final String? followUpReason;

  ModelCreateInfluencerVisitFollowup copyWith({
    String? influencerName,
    String? phone,
    String? place,
    String? influencerType,
    String? visitType,
    String? purpose,
    int? districtId,
    String? districtName,
    String? leadType,
    String? currentProject,
    List<String>? steelUsed,
    String? otherSteels,
    String? totalDealVolume,
    String? status,
    DateTime? followUpDate,
    String? followUpReason,
  }) {
    return ModelCreateInfluencerVisitFollowup(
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
      steelUsed: steelUsed ?? this.steelUsed,
      otherSteels: otherSteels ?? this.otherSteels,
      totalDealVolume: totalDealVolume ?? this.totalDealVolume,
      status: status ?? this.status,
      followUpDate: followUpDate ?? this.followUpDate,
      followUpReason: followUpReason ?? this.followUpReason,
    );
  }

  factory ModelCreateInfluencerVisitFollowup.fromJson(
      Map<String, dynamic> json) {
    return ModelCreateInfluencerVisitFollowup(
      influencerName: json["influencer_name"],
      phone: json["phone"],
      place: json["place"],
      influencerType: json["influencer_type"],
      visitType: json["visit_type"],
      purpose: json["purpose"],
      districtId: json["district_id"],
      leadType: json["lead_type"],
      currentProject: json["current_project"],
      upcomingProject: json["upcoming_project"],
      steelUsed: json["steel_used"] == null
          ? []
          : List<String>.from(json["steel_used"].map((x) => x)),
      otherSteels: json["other_steels"],
      totalDealVolume: json["total_deal_volume"],
      status: json["status"],
      followUpDate: DateTime.tryParse(json["follow_up_date"] ?? ""),
      followUpReason: json["follow_up_reason"],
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
        "current_project": currentProject,
        "steel_used": steelUsed.map((x) => x).toList(),
        "other_steels": otherSteels,
        "total_deal_volume": totalDealVolume,
        "status": status,
        "upcoming_project": upcomingProject,
        "follow_up_date": followUpDate != null
            ? "${followUpDate!.year.toString().padLeft(4, '0')}-${followUpDate!.month.toString().padLeft(2, '0')}-${followUpDate!.day.toString().padLeft(2, '0')}"
            : null,
        "follow_up_reason": followUpReason,
      };
}
