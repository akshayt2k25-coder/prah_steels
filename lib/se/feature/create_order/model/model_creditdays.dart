class ModelCreditdays {
  ModelCreditdays({
    this.daysId,
    this.creditDay,
  });

  final int? daysId;
  final String? creditDay;

  factory ModelCreditdays.fromJson(Map<String, dynamic> json) {
    return ModelCreditdays(
      daysId: json["days_id"] is int
          ? json["days_id"]
          : int.tryParse(json["days_id"]?.toString() ?? ''),
      creditDay: json["credit_day"]?.toString(),
    );
  }
}
