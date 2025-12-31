class ActivityMaiModel {
    ActivityMaiModel({
         this.activity,
         this.questionInputs,
    });

    final ActivityReadModel? activity;
    final List<QuestionInput>? questionInputs;

    factory ActivityMaiModel.fromJson(Map<String, dynamic> json){ 
        return ActivityMaiModel(
            activity: json["activity"] == null ? null : ActivityReadModel.fromJson(json["activity"]),
            questionInputs: json["question_inputs"] == null ? [] : List<QuestionInput>.from(json["question_inputs"]!.map((x) => QuestionInput.fromJson(x))),
        );
    }

}

class QuestionInput {
    QuestionInput({
        required this.activityQuestionLabelsId,
        required this.activityInput,
        this.question,
        this.questionLabel,
    });

    final int? activityQuestionLabelsId;
    final String? activityInput;
    final String? question;
    final QuestionLabel? questionLabel;

    factory QuestionInput.fromJson(Map<String, dynamic> json){ 
        return QuestionInput(
            activityQuestionLabelsId: json["activity_question_labels_id"],
            activityInput: json["activity_input"],
             questionLabel: json["question_label"] == null ? null : QuestionLabel.fromJson(json["question_label"]),
        );
    }
     Map<String, dynamic> toJson() {
    return {
      "activity_question_labels_id": activityQuestionLabelsId,
      "activity_input": activityInput,
      if (question != null) "question": question, // include only if not null
    };
  }


}

class ActivityReadModel {
  ActivityReadModel( {
    this.id,
    this.activityTypeId,
    this.dealerId,
    this.employeeId,
    this.remarks,
    this.assignedDate,
    this.dueDate,
    this.instructions,
    this.recordDetails,
    this.attachments,
    this.completedDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.activityType,
    this.dealer,
  });

  final int? id;
  final int? activityTypeId;
  final int? dealerId;
  final int? employeeId;
  final DateTime? assignedDate;
  final DateTime? dueDate;
  final String? instructions;
  final String? recordDetails;
  final List<String>? attachments;
  final DateTime? completedDate;
  final String? status;
  final String? remarks;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final ActivityType? activityType;
  final Dealer? dealer;

  ActivityReadModel copyWith({
    int? id,
    int? activityTypeId,
    int? dealerId,
    int? employeeId,
    DateTime? assignedDate,
    DateTime? dueDate,
    String? instructions,
    String? recordDetails,
    List<String>? attachments,
    DateTime? completedDate,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    ActivityType? activityType,
    Dealer? dealer,
  }) {
    return ActivityReadModel(
      id: id ?? this.id,
      activityTypeId: activityTypeId ?? this.activityTypeId,
      dealerId: dealerId ?? this.dealerId,
      employeeId: employeeId ?? this.employeeId,
      assignedDate: assignedDate ?? this.assignedDate,
      dueDate: dueDate ?? this.dueDate,
      instructions: instructions ?? this.instructions,
      recordDetails: recordDetails ?? this.recordDetails,
      attachments: attachments ?? this.attachments,
      completedDate: completedDate ?? this.completedDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      activityType: activityType ?? this.activityType,
      dealer: dealer ?? this.dealer,
    );
  }

  factory ActivityReadModel.fromJson(Map<String, dynamic> json) {
    return ActivityReadModel(
      id: json["id"],
      remarks: json["remarks"],
      activityTypeId: json["activity_type_id"],
      dealerId: json["dealer_id"],
      employeeId: json["employee_id"],
      assignedDate: DateTime.tryParse(json["assigned_date"] ?? ""),
      dueDate: DateTime.tryParse(json["due_date"] ?? ""),
      instructions: json["instructions"],
      recordDetails: json["record_details"],
      attachments: json["attachments"] == null
          ? []
          : List<String>.from(json["attachments"]!.map((x) => x)),
      completedDate: DateTime.tryParse(json["completed_date"] ?? ""),
      status: json["status"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      activityType: json["activity_type"] == null
          ? null
          : ActivityType.fromJson(json["activity_type"]),
      dealer: json["dealer"] == null ? null : Dealer.fromJson(json["dealer"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "activity_type_id": activityTypeId,
        "dealer_id": dealerId,
        "employee_id": employeeId,
        "assigned_date":
            "${assignedDate?.year.toString().padLeft(4, '0')}-${assignedDate?.month.toString().padLeft(2, '0')}-${assignedDate?.day.toString().padLeft(2, '0')}",
        "due_date":
            "${dueDate?.year.toString().padLeft(4, '0')}-${dueDate?.month.toString().padLeft(2, '0')}-${dueDate?.day.toString().padLeft(2, '0')}",
        "instructions": instructions,
        "record_details": recordDetails,
        "attachments": attachments?.map((x) => x).toList() ?? [],
        "completed_date":
            "${completedDate?.year.toString().padLeft(4, '0')}-${completedDate?.month.toString().padLeft(2, '0')}-${completedDate?.day.toString().padLeft(2, '0')}",
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "activity_type": activityType?.toJson(),
        "dealer": dealer?.toJson(),
      };

  @override
  String toString() {
    return "$id, $activityTypeId, $dealerId, $employeeId, $assignedDate, $dueDate, $instructions, $recordDetails, $attachments, $completedDate, $status, $createdAt, $updatedAt, $activityType, $dealer, ";
  }
}

class ActivityType {
  ActivityType({
    required this.id,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.questionLabels,
  });

  final int? id;
  final String? name;
  final String? status;
  final dynamic createdAt;
  final dynamic updatedAt;
  final dynamic deletedAt;
  final List<QuestionLabel> questionLabels;

  ActivityType copyWith({
    int? id,
    String? name,
    String? status,
    dynamic createdAt,
    dynamic updatedAt,
    dynamic deletedAt,
    List<QuestionLabel>? questionLabels,
  }) {
    return ActivityType(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      questionLabels: questionLabels ?? this.questionLabels,
    );
  }

  factory ActivityType.fromJson(Map<String, dynamic> json) {
    return ActivityType(
      id: json["id"],
      name: json["name"],
      status: json["status"],
      createdAt: json["created_at"],
      updatedAt: json["updated_at"],
      deletedAt: json["deleted_at"],
      questionLabels: json["question_labels"] == null
          ? []
          : List<QuestionLabel>.from(
              json["question_labels"]!.map((x) => QuestionLabel.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "deleted_at": deletedAt,
        "question_labels": questionLabels.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return "$id, $name, $status, $createdAt, $updatedAt, $deletedAt, $questionLabels, ";
  }
}

class Dealer {
  Dealer({
    required this.id,
    required this.dealerCode,
    required this.dealerName,
    required this.phone,
    required this.email,
    required this.address,
    required this.userZone,
    required this.pincode,
    required this.state,
    required this.district,
    required this.taluk,
    required this.tripRouteId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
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
  final int? tripRouteId;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Dealer copyWith({
    int? id,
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
    int? tripRouteId,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Dealer(
      id: id ?? this.id,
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
      tripRouteId: tripRouteId ?? this.tripRouteId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      id: json["id"],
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
      tripRouteId: json["trip_route_id"],
      status: json["status"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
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
        "trip_route_id": tripRouteId,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $dealerCode, $dealerName, $phone, $email, $address, $userZone, $pincode, $state, $district, $taluk, $tripRouteId, $status, $createdAt, $updatedAt, ";
  }
}

class QuestionLabel {
  QuestionLabel({
    required this.id,
    required this.activityTypesId,
    required this.type,
    required this.labelName,
    required this.labelOptions,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int activityTypesId;
  final String type;
  final String labelName;
  final String labelOptions;
  final DateTime? createdAt;
  final dynamic updatedAt;

  QuestionLabel copyWith({
    int? id,
    int? activityTypesId,
    String? type,
    String? labelName,
    String? labelOptions,
    DateTime? createdAt,
    dynamic updatedAt,
  }) {
    return QuestionLabel(
      id: id ?? this.id,
      activityTypesId: activityTypesId ?? this.activityTypesId,
      type: type ?? this.type,
      labelName: labelName ?? this.labelName,
      labelOptions: labelOptions ?? this.labelOptions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory QuestionLabel.fromJson(Map<String, dynamic> json) {
    return QuestionLabel(
      id: json["id"] ?? 0,
      activityTypesId: json["activity_types_id"] ?? 0,
      type: json["type"] ?? "",
      labelName: json["label_name"] ?? "",
      labelOptions: json["label_options"] ?? "",
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: json["updated_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "activity_types_id": activityTypesId,
        "type": type,
        "label_name": labelName,
        "label_options": labelOptions,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt,
      };

  @override
  String toString() {
    return "$id, $activityTypesId, $type, $labelName, $labelOptions, $createdAt, $updatedAt, ";
  }
}
