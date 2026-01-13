// class ModelDistrict {
//     ModelDistrict({
//         required this.districtId,
//         required this.districtName,
//     });

//     final int districtId;
//     final String districtName;

//     ModelDistrict copyWith({
//         int? districtId,
//         String? districtName,
//     }) {
//         return ModelDistrict(
//             districtId: districtId ?? this.districtId,
//             districtName: districtName ?? this.districtName,
//         );
//     }

//     factory ModelDistrict.fromJson(Map<String, dynamic> json){ 
//         return ModelDistrict(
//             districtId: json["district_id"] ?? 0,
//             districtName: json["district_name"] ?? "",
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "district_id": districtId,
//         "district_name": districtName,
//     };

//     @override
//     String toString(){
//         return "$districtId, $districtName, ";
//     }
// }
