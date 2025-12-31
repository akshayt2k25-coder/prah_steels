// class ModelUpdateclaim {
//     ModelUpdateclaim({
//         required this.id,
//         required this.employeeId,
//         required this.leaveTypeId,
//         required this.fromDate,
//         required this.toDate,
//         required this.leaveDuration,
//         required this.reason,
//         required this.createdAt,
//         required this.updatedAt,
//         required this.claimImage,
//         required this.status,
//     });

//     final int id;
//     final int employeeId;
//     final int leaveTypeId;
//     final DateTime? fromDate;
//     final DateTime? toDate;
//     final String leaveDuration;
//     final String reason;
//     final DateTime? createdAt;
//     final DateTime? updatedAt;
//     final String claimImage;
//     final String status;

//     ModelUpdateclaim copyWith({
//         int? id,
//         int? employeeId,
//         int? leaveTypeId,
//         DateTime? fromDate,
//         DateTime? toDate,
//         String? leaveDuration,
//         String? reason,
//         DateTime? createdAt,
//         DateTime? updatedAt,
//         String? claimImage,
//         String? status,
//     }) {
//         return ModelUpdateclaim(
//             id: id ?? this.id,
//             employeeId: employeeId ?? this.employeeId,
//             leaveTypeId: leaveTypeId ?? this.leaveTypeId,
//             fromDate: fromDate ?? this.fromDate,
//             toDate: toDate ?? this.toDate,
//             leaveDuration: leaveDuration ?? this.leaveDuration,
//             reason: reason ?? this.reason,
//             createdAt: createdAt ?? this.createdAt,
//             updatedAt: updatedAt ?? this.updatedAt,
//             claimImage: claimImage ?? this.claimImage,
//             status: status ?? this.status,
//         );
//     }

//     factory ModelUpdateclaim.fromJson(Map<String, dynamic> json){ 
//         return ModelUpdateclaim(
//             id: json["id"] ?? 0,
//             employeeId: json["employee_id"] ?? 0,
//             leaveTypeId: json["leave_type_id"] ?? 0,
//             fromDate: DateTime.tryParse(json["from_date"] ?? ""),
//             toDate: DateTime.tryParse(json["to_date"] ?? ""),
//             leaveDuration: json["leave_duration"] ?? "",
//             reason: json["reason"] ?? "",
//             createdAt: DateTime.tryParse(json["created_at"] ?? ""),
//             updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
//             claimImage: json["claim_image"] ?? "",
//             status: json["status"] ?? "",
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "id": id,
//         "employee_id": employeeId,
//         "leave_type_id": leaveTypeId,
//         "from_date": "${fromDate?.year.toString().padLeft(4,'0')}-${fromDate?.month.toString().padLeft(2,'0')}-${fromDate?.day.toString().padLeft(2,'0')}",
//         "to_date": "${toDate?.year.toString().padLeft(4,'0')}-${toDate?.month.toString().padLeft(2,'0')}-${toDate?.day.toString().padLeft(2,'0')}",
//         "leave_duration": leaveDuration,
//         "reason": reason,
//         "created_at": createdAt?.toIso8601String(),
//         "updated_at": updatedAt?.toIso8601String(),
//         "claim_image": claimImage,
//         "status": status,
//     };

//     @override
//     String toString(){
//         return "$id, $employeeId, $leaveTypeId, $fromDate, $toDate, $leaveDuration, $reason, $createdAt, $updatedAt, $claimImage, $status, ";
//     }
// }
