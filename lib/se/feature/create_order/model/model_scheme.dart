class ModelScheme {
  ModelScheme({
    this.schemeId,
    this.scheme,
  });

  final int? schemeId;
  final String? scheme;

  factory ModelScheme.fromJson(Map<String, dynamic> json) {
    return ModelScheme(
      schemeId: json["scheme_id"],
      scheme: json["scheme"],
    );
  }
}
