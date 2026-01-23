class ModelAsooutstandingpaymentaddcommitment {
  ModelAsooutstandingpaymentaddcommitment({
    this.commitments,
  });

  final List<Commitment>? commitments;

  ModelAsooutstandingpaymentaddcommitment copyWith({
    List<Commitment>? commitments,
  }) {
    return ModelAsooutstandingpaymentaddcommitment(
      commitments: commitments ?? this.commitments,
    );
  }

  factory ModelAsooutstandingpaymentaddcommitment.fromJson(
      Map<String, dynamic> json) {
    return ModelAsooutstandingpaymentaddcommitment(
      commitments: json["commitments"] == null
          ? null
          : List<Commitment>.from(
              json["commitments"]!.map((x) => Commitment.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "commitments": commitments?.map((x) => x.toJson()).toList() ?? [],
      };

  @override
  String toString() {
    return "$commitments";
  }
}

class Commitment {
  Commitment({
    this.committedDate,
    this.committedAmount,
  });

  final String? committedDate;
  final double? committedAmount;

  Commitment copyWith({
    String? committedDate,
    double? committedAmount,
  }) {
    return Commitment(
      committedDate: committedDate ?? this.committedDate,
      committedAmount: committedAmount ?? this.committedAmount,
    );
  }

  factory Commitment.fromJson(Map<String, dynamic> json) {
    return Commitment(
      committedDate:
          json["committed_date"] != null ? json["committed_date"] ?? "" : null,
      committedAmount: json["committed_amount"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "committed_date": committedDate != null ? committedDate : null,
        "committed_amount": committedAmount ?? 0,
      };

  @override
  String toString() {
    return "$committedDate, $committedAmount";
  }
}
