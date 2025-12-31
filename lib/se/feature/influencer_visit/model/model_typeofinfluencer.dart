class ModelTypeofInfluencer {
  ModelTypeofInfluencer({
    this.influencerTypeId,
    this.name,
  });

  final int? influencerTypeId;
  final String? name;

  factory ModelTypeofInfluencer.fromJson(Map<String, dynamic> json) {
    return ModelTypeofInfluencer(
      influencerTypeId: json['influencer_type_id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'influencer_type_id': influencerTypeId,
      'name': name,
    };
  }

  ModelTypeofInfluencer copyWith({
    int? influencerTypeId,
    String? name,
  }) {
    return ModelTypeofInfluencer(
      influencerTypeId: influencerTypeId ?? this.influencerTypeId,
      name: name ?? this.name,
    );
  }
}
