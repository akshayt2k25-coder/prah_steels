class ModelPurposeofvisit {
  ModelPurposeofvisit({
    this.purposeId,
    this.purpose,
  });

  final int? purposeId;
  final String? purpose;

  ModelPurposeofvisit copyWith({
    int? purposeId,
    String? purpose,
  }) {
    return ModelPurposeofvisit(
      purposeId: purposeId ?? this.purposeId,
      purpose: purpose ?? this.purpose,
    );
  }

  factory ModelPurposeofvisit.fromJson(Map<String, dynamic> json) {
    return ModelPurposeofvisit(
      purposeId: json["purpose_id"],
      purpose: json["purpose"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "purpose_id": purposeId,
      "purpose": purpose,
    };
  }

  @override
  String toString() {
    return 'ModelPurposeofvisit(purposeId: $purposeId, purpose: $purpose)';
  }
}
