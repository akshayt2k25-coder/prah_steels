class ModelCreateInfluencerVisitOpen {
  ModelCreateInfluencerVisitOpen({
    this.influencerName,
    this.phone,
    this.place,
    this.influencerType,
    this.visitType,
    this.purpose,
    this.districtId,
    this.districtName,
    this.leadType,
    this.currentProject,
    this.upcomingProject,
    List<String>? steelUsed,
    this.otherSteels,
    this.totalDealVolume,
    this.status,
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
  final String? currentProject;
  final String? upcomingProject;
  final List<String> steelUsed;
  final String? otherSteels;
  final String? totalDealVolume;
  final String? status;

  ModelCreateInfluencerVisitOpen copyWith({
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
    String? upcomingProject,
    List<String>? steelUsed,
    String? otherSteels,
    String? totalDealVolume,
    String? status,
  }) {
    return ModelCreateInfluencerVisitOpen(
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
      upcomingProject: upcomingProject ?? this.upcomingProject,
      steelUsed: steelUsed ?? this.steelUsed,
      otherSteels: otherSteels ?? this.otherSteels,
      totalDealVolume: totalDealVolume ?? this.totalDealVolume,
      status: status ?? this.status,
    );
  }

  factory ModelCreateInfluencerVisitOpen.fromJson(Map<String, dynamic> json) {
    return ModelCreateInfluencerVisitOpen(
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
        "upcoming_project": upcomingProject,
        "steel_used": steelUsed.map((x) => x).toList(),
        "other_steels": otherSteels,
        "total_deal_volume": totalDealVolume,
        "status": status,
      };
}
