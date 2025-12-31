class ModelLeadType {
  ModelLeadType({
    this.leadTypeId,
    this.type,
  });

  final int? leadTypeId;
  final String? type;

  ModelLeadType copyWith({
    int? leadTypeId,
    String? type,
  }) {
    return ModelLeadType(
      leadTypeId: leadTypeId ?? this.leadTypeId,
      type: type ?? this.type,
    );
  }

  factory ModelLeadType.fromJson(Map<String, dynamic> json) {
    return ModelLeadType(
      leadTypeId: json['lead_type_id'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() => {
        'lead_type_id': leadTypeId,
        'type': type,
      };
}
