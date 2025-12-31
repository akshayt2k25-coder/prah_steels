class ModelInfluencerList {
  ModelInfluencerList({
    this.id,
    this.influencerName,
    this.purpose,
    this.createdAt,
    this.followUpDate,
    this.status,
  });

  final int? id;
  final String? influencerName;
  final String? purpose;
  final String? createdAt;
  final dynamic followUpDate;
  final String? status;

  ModelInfluencerList copyWith({
    int? id,
    String? influencerName,
    String? purpose,
    String? createdAt,
    dynamic? followUpDate,
    String? status,
  }) {
    return ModelInfluencerList(
      id: id ?? this.id,
      influencerName: influencerName ?? this.influencerName,
      purpose: purpose ?? this.purpose,
      createdAt: createdAt ?? this.createdAt,
      followUpDate: followUpDate ?? this.followUpDate,
      status: status ?? this.status,
    );
  }

  factory ModelInfluencerList.fromJson(Map<String, dynamic> json) {
    return ModelInfluencerList(
      id: json["id"],
      influencerName: json["influencer_name"],
      purpose: json["purpose"],
      createdAt: json["created_at"],
      followUpDate: json["follow_up_date"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "influencer_name": influencerName,
        "purpose": purpose,
        "created_at": createdAt,
        "follow_up_date": followUpDate,
        "status": status,
      };
}
