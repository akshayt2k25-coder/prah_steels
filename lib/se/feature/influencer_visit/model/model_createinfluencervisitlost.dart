class ModelCreateInfluencerVisitLost {
  ModelCreateInfluencerVisitLost({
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
    this.lostDetails,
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
  final CreateinfluencerLostDetails? lostDetails;

  ModelCreateInfluencerVisitLost copyWith({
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
    CreateinfluencerLostDetails? lostDetails,
  }) {
    return ModelCreateInfluencerVisitLost(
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
      lostDetails: lostDetails ?? this.lostDetails,
    );
  }

  factory ModelCreateInfluencerVisitLost.fromJson(Map<String, dynamic> json) {
    return ModelCreateInfluencerVisitLost(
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
      lostDetails: json["lost_details"] != null
          ? CreateinfluencerLostDetails.fromJson(json["lost_details"])
          : null,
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
        "lost_details": lostDetails?.toJson(),
      };
}

class CreateinfluencerLostDetails {
  CreateinfluencerLostDetails({
    this.lostVolume,
    this.lostToCompetitor,
    this.otherCompetitor,
    this.reasonForLost,
  });

  final num? lostVolume;
  final String? lostToCompetitor;
  final String? otherCompetitor;
  final String? reasonForLost;

  CreateinfluencerLostDetails copyWith({
    num? lostVolume,
    String? lostToCompetitor,
    String? otherCompetitor,
    String? reasonForLost,
  }) {
    return CreateinfluencerLostDetails(
      lostVolume: lostVolume ?? this.lostVolume,
      lostToCompetitor: lostToCompetitor ?? this.lostToCompetitor,
      otherCompetitor: otherCompetitor ?? this.otherCompetitor,
      reasonForLost: reasonForLost ?? this.reasonForLost,
    );
  }

  factory CreateinfluencerLostDetails.fromJson(Map<String, dynamic> json) {
    return CreateinfluencerLostDetails(
      lostVolume: json["lost_volume"],
      lostToCompetitor: json["lost_to_competitor"],
      otherCompetitor: json["competitor_name"],
      reasonForLost: json["reason_for_lost"],
    );
  }

  Map<String, dynamic> toJson() => {
        "lost_volume": lostVolume,
        "lost_to_competitor": lostToCompetitor,
        'competitor_name': otherCompetitor,
        "reason_for_lost": reasonForLost,
      };
}
