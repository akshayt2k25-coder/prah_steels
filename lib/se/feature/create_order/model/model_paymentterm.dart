class ModelPaymentterms {
  final int? paymentTermsId;
  final String? paymentTermsName;

  ModelPaymentterms({
    this.paymentTermsId,
    this.paymentTermsName,
  });

  factory ModelPaymentterms.fromJson(Map<String, dynamic> json) {
    return ModelPaymentterms(
      paymentTermsId: json['payment_terms_id'],
      paymentTermsName: json['payment_terms_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payment_terms_id': paymentTermsId,
      'payment_terms_name': paymentTermsName,
    };
  }

  @override
  String toString() =>
      'ModelPaymentterms(id: $paymentTermsId, name: $paymentTermsName)';
}
