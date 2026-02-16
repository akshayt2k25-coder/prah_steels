class Modelchangepassword {
  Modelchangepassword({
    this.newPassword,
    this.newPasswordConfirmation,
  });

  final String? newPassword;
  final String? newPasswordConfirmation;

  Modelchangepassword copyWith({
    String? newPassword,
    String? newPasswordConfirmation,
  }) {
    return Modelchangepassword(
      newPassword: newPassword ?? this.newPassword,
      newPasswordConfirmation:
          newPasswordConfirmation ?? this.newPasswordConfirmation,
    );
  }

  factory Modelchangepassword.fromJson(Map<String, dynamic> json) {
    return Modelchangepassword(
      newPassword: json["new_password"] as String?,
      newPasswordConfirmation:
          json["new_password_confirmation"] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        "new_password": newPassword,
        "new_password_confirmation": newPasswordConfirmation,
      };

  @override
  String toString() {
    return "newPassword: $newPassword, newPasswordConfirmation: $newPasswordConfirmation";
  }
}
