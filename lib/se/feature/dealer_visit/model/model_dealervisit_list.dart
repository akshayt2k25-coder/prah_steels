class ModelDealervisitlist {
  ModelDealervisitlist({
    this.dealerVisitId,
    this.dealerName,
    this.date,
    this.purposeOfVisit,
  });

  final int? dealerVisitId;
  final String? dealerName;
  final String? date;
  final String? purposeOfVisit;

  ModelDealervisitlist copyWith({
    int? dealerVisitId,
    String? dealerName,
    String? date,
    String? purposeOfVisit,
  }) {
    return ModelDealervisitlist(
      dealerVisitId: dealerVisitId ?? this.dealerVisitId,
      dealerName: dealerName ?? this.dealerName,
      date: date ?? this.date,
      purposeOfVisit: purposeOfVisit ?? this.purposeOfVisit,
    );
  }

  factory ModelDealervisitlist.fromJson(Map<String, dynamic> json) {
    return ModelDealervisitlist(
      dealerVisitId: json["dealer_visit_id"],
      dealerName: json["dealer_name"],
      date: json["date"],
      purposeOfVisit: json["purpose_of_visit"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "dealer_visit_id": dealerVisitId,
      "dealer_name": dealerName,
      "date": date,
      "purpose_of_visit": purposeOfVisit,
    };
  }

  @override
  String toString() {
    return 'ModelDealervisitlist(dealerVisitId: $dealerVisitId, dealerName: $dealerName, date: $date, purposeOfVisit: $purposeOfVisit)';
  }
}
