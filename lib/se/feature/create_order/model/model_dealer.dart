class DealerModel {
  DealerModel({
    this.dealerId,
    this.dealerCode,
    this.dealerName,
    this.phone,
    this.email,
    this.address,
    this.userZone,
    this.pincode,
    this.state,
    this.district,
    this.taluk,
  });

  final int? dealerId;
  final String? dealerCode;
  final String? dealerName;
  final String? phone;
  final String? email;
  final String? address;
  final String? userZone;
  final String? pincode;
  final String? state;
  final String? district;
  final String? taluk;

  DealerModel copyWith({
    int? dealerId,
    String? dealerCode,
    String? dealerName,
    String? phone,
    String? email,
    String? address,
    String? userZone,
    String? pincode,
    String? state,
    String? district,
    String? taluk,
  }) {
    return DealerModel(
      dealerId: dealerId ?? this.dealerId,
      dealerCode: dealerCode ?? this.dealerCode,
      dealerName: dealerName ?? this.dealerName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      userZone: userZone ?? this.userZone,
      pincode: pincode ?? this.pincode,
      state: state ?? this.state,
      district: district ?? this.district,
      taluk: taluk ?? this.taluk,
    );
  }

  factory DealerModel.fromJson(Map<String, dynamic> json) {
    return DealerModel(
      dealerId: json["dealer_id"],
      dealerCode: json["dealer_code"],
      dealerName: json["dealer_name"],
      phone: json["phone"],
      email: json["email"],
      address: json["address"],
      userZone: json["user_zone"],
      pincode: json["pincode"],
      state: json["state"],
      district: json["district"],
      taluk: json["taluk"],
    );
  }

  Map<String, dynamic> toJson() => {
        "dealer_id": dealerId,
        "dealer_code": dealerCode,
        "dealer_name": dealerName,
        "phone": phone,
        "email": email,
        "address": address,
        "user_zone": userZone,
        "pincode": pincode,
        "state": state,
        "district": district,
        "taluk": taluk,
      };

  @override
  String toString() {
    return "$dealerId, $dealerCode, $dealerName, $phone, $email, $address, $userZone, $pincode, $state, $district, $taluk, ";
  }
}
