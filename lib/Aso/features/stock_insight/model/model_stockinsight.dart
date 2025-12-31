// class ModelAsostockinsight {
//   ModelAsostockinsight({
//     this.warehouse,
//     this.stocks,
//   });

//   final Warehouse? warehouse;
//   final List<Stock>? stocks;

//   ModelAsostockinsight copyWith({
//     Warehouse? warehouse,
//     List<Stock>? stocks,
//   }) {
//     return ModelAsostockinsight(
//       warehouse: warehouse ?? this.warehouse,
//       stocks: stocks ?? this.stocks,
//     );
//   }

//   factory ModelAsostockinsight.fromJson(Map<String, dynamic> json) {
//     return ModelAsostockinsight(
//       warehouse: json["warehouse"] == null
//           ? null
//           : Warehouse.fromJson(json["warehouse"]),
//       stocks: json["stocks"] == null
//           ? null
//           : List<Stock>.from(json["stocks"]!.map((x) => Stock.fromJson(x))),
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "warehouse": warehouse?.toJson(),
//         "stocks": stocks?.map((x) => x.toJson()).toList(),
//       };

//   @override
//   String toString() {
//     return "$warehouse, $stocks";
//   }
// }

// class Stock {
//   Stock({
//     this.productDetailsId,
//     this.productName,
//     this.productType,
//     this.itemProfile,
//     this.itemThickness,
//     this.primaryGroup,
//     this.totalAvailableQty,
//     this.stockQuantity,
//     this.availabilityStatus,
//   });

//   final int? productDetailsId;
//   final String? productName;
//   final String? productType;
//   final String? itemProfile;
//   final String? itemThickness;
//   final String? primaryGroup;
//   final String? totalAvailableQty;
//   final String? stockQuantity;
//   final String? availabilityStatus;

//   Stock copyWith({
//     int? productDetailsId,
//     String? productName,
//     String? productType,
//     String? itemProfile,
//     String? itemThickness,
//     String? primaryGroup,
//     String? totalAvailableQty,
//     String? stockQuantity,
//     String? availabilityStatus,
//   }) {
//     return Stock(
//       productDetailsId: productDetailsId ?? this.productDetailsId,
//       productName: productName ?? this.productName,
//       productType: productType ?? this.productType,
//       itemProfile: itemProfile ?? this.itemProfile,
//       itemThickness: itemThickness ?? this.itemThickness,
//       primaryGroup: primaryGroup ?? this.primaryGroup,
//       totalAvailableQty: totalAvailableQty ?? this.totalAvailableQty,
//       stockQuantity: stockQuantity ?? this.stockQuantity,
//       availabilityStatus: availabilityStatus ?? this.availabilityStatus,
//     );
//   }

//   factory Stock.fromJson(Map<String, dynamic> json) {
//     return Stock(
//       productDetailsId: json["product_details_id"], // Nullable
//       productName: json["product_name"], // Nullable
//       productType: json["product_type"], // Nullable
//       itemProfile: json["item_profile"], // Nullable
//       itemThickness: json["item_thickness"], // Nullable
//       primaryGroup: json["primary_group"], // Nullable
//       totalAvailableQty: json["total_available_qty"], // Nullable
//       stockQuantity: json["stock_quantity"], // Nullable
//       availabilityStatus: json["availability_status"], // Nullable
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "product_details_id": productDetailsId,
//         "product_name": productName,
//         "product_type": productType,
//         "item_profile": itemProfile,
//         "item_thickness": itemThickness,
//         "primary_group": primaryGroup,
//         "total_available_qty": totalAvailableQty,
//         "stock_quantity": stockQuantity,
//         "availability_status": availabilityStatus,
//       };

//   @override
//   String toString() {
//     return "$productDetailsId, $productName, $productType, $itemProfile, $itemThickness, $primaryGroup, $totalAvailableQty, $stockQuantity, $availabilityStatus";
//   }
// }

// class Warehouse {
//   Warehouse({
//     this.id,
//     this.name,
//     this.latitude,
//     this.longitude,
//     this.distanceKm,
//   });

//   final int? id; // Nullable warehouse ID
//   final String? name; // Nullable warehouse name
//   final String? latitude; // Nullable latitude
//   final String? longitude; // Nullable longitude
//   final double? distanceKm; // Nullable distance in km

//   Warehouse copyWith({
//     int? id,
//     String? name,
//     String? latitude,
//     String? longitude,
//     double? distanceKm,
//   }) {
//     return Warehouse(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       latitude: latitude ?? this.latitude,
//       longitude: longitude ?? this.longitude,
//       distanceKm: distanceKm ?? this.distanceKm,
//     );
//   }

//   factory Warehouse.fromJson(Map<String, dynamic> json) {
//     return Warehouse(
//       id: json["id"], // Nullable
//       name: json["name"], // Nullable
//       latitude: json["latitude"], // Nullable
//       longitude: json["longitude"], // Nullable
//       distanceKm: json["distance_km"], // Nullable
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "latitude": latitude,
//         "longitude": longitude,
//         "distance_km": distanceKm,
//       };

//   @override
//   String toString() {
//     return "$id, $name, $latitude, $longitude, $distanceKm";
//   }
// }
