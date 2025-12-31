import 'package:prabhusteels/Se/feature/se_routes/model/modal_todayroutes.dart';

// class Modelroutereschedule {
//     Modelroutereschedule({
//         required this.routes,
//     });
//     final List<RouteModel> routes;
//     Modelroutereschedule copyWith({
//         List<RouteModel>? routes,
//     }) {
//         return Modelroutereschedule(
//             routes: routes ?? this.routes,
//         );
//     }
//     factory Modelroutereschedule.fromJson(Map<String, dynamic> json){ 
//         return Modelroutereschedule(
//             routes: json["routes"] == null ? [] : List<RouteModel>.from(json["routes"]!.map((x) => RouteModel.fromJson(x))),
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "routes": routes.map((x) => x?.toJson()).toList(),
//     };

//     @override
//     String toString(){
//         return "$routes, ";
//     }
// }

// class RouteModel {
//     RouteModel({
//         required this.assignRouteId,
//         required this.newDate,
//         required this.subLocations,
//     });

//     final int? assignRouteId;
//     final String? newDate;
//     final List<SubLocation> subLocations;

//     RouteModel copyWith({
//         int? assignRouteId,
//         String? newDate,
//         List<SubLocation>? subLocations,
//     }) {
//         return RouteModel(
//             assignRouteId: assignRouteId ?? this.assignRouteId,
//             newDate: newDate ?? this.newDate,
//             subLocations: subLocations ?? this.subLocations,
//         );
//     }

//     factory RouteModel.fromJson(Map<String, dynamic> json){ 
//         return RouteModel(
//             assignRouteId: json["assign_route_id"],
//             newDate: json["new_date"] ?? "",
//             subLocations: json["sub_locations"] == null ? [] : List<SubLocation>.from(json["sub_locations"]!.map((x) => SubLocation.fromJson(x))),
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "assign_route_id": assignRouteId,
//         "new_date": newDate,
//         "sub_locations": subLocations.map((x) => x?.toJson()).toList(),
//     };

//     @override
//     String toString(){
//         return "$assignRouteId, $newDate, $subLocations, ";
//     }
// }


