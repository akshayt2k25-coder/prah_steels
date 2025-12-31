// class ModelLeavetype {
//     ModelLeavetype({
//         required this.leaveTypeId,
//         required this.leaveType,
//         required this.leaveTypeStatus,
//     });

//     final int leaveTypeId;
//     final String leaveType;
//     final String leaveTypeStatus;

//     ModelLeavetype copyWith({
//         int? leaveTypeId,
//         String? leaveType,
//         String? leaveTypeStatus,
//     }) {
//         return ModelLeavetype(
//             leaveTypeId: leaveTypeId ?? this.leaveTypeId,
//             leaveType: leaveType ?? this.leaveType,
//             leaveTypeStatus: leaveTypeStatus ?? this.leaveTypeStatus,
//         );
//     }

//     factory ModelLeavetype.fromJson(Map<String, dynamic> json){ 
//         return ModelLeavetype(
//             leaveTypeId: json["leave_type_id"] ?? 0,
//             leaveType: json["leave_type"] ?? "",
//             leaveTypeStatus: json["leave_type_status"] ?? "",
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "leave_type_id": leaveTypeId,
//         "leave_type": leaveType,
//         "leave_type_status": leaveTypeStatus,
//     };

//     @override
//     String toString(){
//         return "$leaveTypeId, $leaveType, $leaveTypeStatus, ";
//     }
// }
