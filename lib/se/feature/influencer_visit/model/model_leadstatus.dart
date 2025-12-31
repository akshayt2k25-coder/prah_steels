class ModelLeadstatus {
  ModelLeadstatus({
    this.status,
  });

  final String? status;

  ModelLeadstatus copyWith({
    String? status,
  }) {
    return ModelLeadstatus(
      status: status ?? this.status,
    );
  }

  factory ModelLeadstatus.fromJson(Map<String, dynamic> json) {
    return ModelLeadstatus(
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
      };
}
