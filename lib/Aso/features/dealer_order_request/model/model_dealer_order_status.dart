class ModelAsodealerorderrequestacceptreject {
  ModelAsodealerorderrequestacceptreject({
    this.status,
    this.reasonForRejection,
  });

  final String? status;  // nullable field
  final String? reasonForRejection;  // nullable field

  ModelAsodealerorderrequestacceptreject copyWith({
    String? status,
    String? reasonForRejection,
  }) {
    return ModelAsodealerorderrequestacceptreject(
      status: status ?? this.status,
      reasonForRejection: reasonForRejection ?? this.reasonForRejection,
    );
  }

  factory ModelAsodealerorderrequestacceptreject.fromJson(Map<String, dynamic> json) {
    return ModelAsodealerorderrequestacceptreject(
      status: json["status"] as String?,  // nullable field
      reasonForRejection: json["reason_for_rejection"] as String?,  // nullable field
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "reason_for_rejection": reasonForRejection,
      };

  @override
  String toString() {
    return "${status ?? 'null'}, ${reasonForRejection ?? 'null'}";
  }
}
