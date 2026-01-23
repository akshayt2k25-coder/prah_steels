class ModelAsodealerorderrequestacceptreject {
  ModelAsodealerorderrequestacceptreject({
    this.status,
    this.reasonForRejection,
  });

  final String? status; 
  final String? reasonForRejection; 

  ModelAsodealerorderrequestacceptreject copyWith({
    String? status,
    String? reasonForRejection,
  }) {
    return ModelAsodealerorderrequestacceptreject(
      status: status ?? this.status,
      reasonForRejection: reasonForRejection ?? this.reasonForRejection,
    );
  }

  factory ModelAsodealerorderrequestacceptreject.fromJson(
      Map<String, dynamic> json) {
    return ModelAsodealerorderrequestacceptreject(
      status: json["status"] as String?, 
      reasonForRejection:
          json["reason_for_rejection"] as String?, 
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
