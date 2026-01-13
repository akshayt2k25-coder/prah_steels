// class ModelRoute {
//     ModelRoute({
//          this.routeId,
//          this.routeName,
//          this.locations,
       
//          this.status,
//     });

//     final int? routeId;
//     final String? routeName;
//     final String? locations;
    
//     final String? status;

//     ModelRoute copyWith({
//         int? routeId,
//         String? routeName,
//         String? locations,
     
//         String? status,
//     }) {
//         return ModelRoute(
//             routeId: routeId ?? this.routeId,
//             routeName: routeName ?? this.routeName,
//             locations: locations ?? this.locations,
          
//             status: status ?? this.status,
//         );
//     }

//     factory ModelRoute.fromJson(Map<String, dynamic> json){ 
//         return ModelRoute(
//             routeId: json["assign_route_id"] ?? 0,
//             routeName: json["route_name"] ?? "",
//             locations: json["locations"] ?? "",
         
//             status: json["status"] ?? "",
//         );
//     }

//     Map<String, dynamic> toJson() => {
//         "assign_route_id": routeId,
//         "route_name": routeName,
//         "locations": locations,
       
//         "status": status,
//     };

//     @override
//     String toString(){
//         return "$routeId, $routeName, $locations, $status, ";
//     }
// }
