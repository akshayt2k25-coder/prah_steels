class DealerUserModel {
    DealerUserModel({
         this.id,
         this.dealerCode,
         this.name,
         this.email,
         this.phone,
         this.address,
         this.gstNo,
         this.panNo,
         this.status,
         this.createdAt,
    });

    final int? id;
    final String? dealerCode;
    final String? name;
    final String? email;
    final String? phone;
    final String? address;
    final dynamic gstNo;
    final dynamic panNo;
    final String? status;
    final DateTime? createdAt;

    DealerUserModel copyWith({
        int? id,
        String? dealerCode,
        String? name,
        String? email,
        String? phone,
        String? address,
        dynamic gstNo,
        dynamic panNo,
        String? status,
        DateTime? createdAt,
    }) {
        return DealerUserModel(
            id: id ?? this.id,
            dealerCode: dealerCode ?? this.dealerCode,
            name: name ?? this.name,
            email: email ?? this.email,
            phone: phone ?? this.phone,
            address: address ?? this.address,
            gstNo: gstNo ?? this.gstNo,
            panNo: panNo ?? this.panNo,
            status: status ?? this.status,
            createdAt: createdAt ?? this.createdAt,
        );
    }

    factory DealerUserModel.fromJson(Map<String, dynamic> json){ 
        return DealerUserModel(
            id: json["id"],
            dealerCode: json["dealer_code"],
            name: json["name"],
            email: json["email"],
            phone: json["phone"],
            address: json["address"],
            gstNo: json["gst_no"],
            panNo: json["pan_no"],
            status: json["status"],
            createdAt: DateTime.tryParse(json["created_at"] ?? ""),
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "dealer_code": dealerCode,
        "name": name,
        "email": email,
        "phone": phone,
        "address": address,
        "gst_no": gstNo,
        "pan_no": panNo,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
    };

    @override
    String toString(){
        return "$id, $dealerCode, $name, $email, $phone, $address, $gstNo, $panNo, $status, $createdAt, ";
    }
}
