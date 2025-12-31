class TargetModel {
    TargetModel({
         this.employee,
         this.target,
         this.achieved,
    });

    final Employee? employee;
    final TargetSecModel? target;
    final Achieved? achieved;

    TargetModel copyWith({
        Employee? employee,
        dynamic? target,
        Achieved? achieved,
    }) {
        return TargetModel(
            employee: employee ?? this.employee,
            target: target ?? this.target,
            achieved: achieved ?? this.achieved,
        );
    }

    factory TargetModel.fromJson(Map<String, dynamic> json){ 
        return TargetModel(
            employee: json["employee"] == null ? null : Employee.fromJson(json["employee"]),
            target: json["target"]==null?null:TargetSecModel.fromJson(json["target"]),
            achieved: json["achieved"] == null ? null : Achieved.fromJson(json["achieved"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "employee": employee?.toJson(),
        "target": target,
        "achieved": achieved?.toJson(),
    };

    @override
    String toString(){
        return "$employee, $target, $achieved, ";
    }
}

class Achieved {
    Achieved({
        required this.uniqueLeads,
        required this.customerVisit,
        required this.aashiyana,
        required this.orderQuantity,
    });

    final int? uniqueLeads;
    final int? customerVisit;
    final int? aashiyana;
    final int? orderQuantity;

    Achieved copyWith({
        int? uniqueLeads,
        int? customerVisit,
        int? aashiyana,
        int? orderQuantity,
    }) {
        return Achieved(
            uniqueLeads: uniqueLeads ?? this.uniqueLeads,
            customerVisit: customerVisit ?? this.customerVisit,
            aashiyana: aashiyana ?? this.aashiyana,
            orderQuantity: orderQuantity ?? this.orderQuantity,
        );
    }

    factory Achieved.fromJson(Map<String, dynamic> json){ 
        return Achieved(
            uniqueLeads: json["unique_leads"],
            customerVisit: json["customer_visit"],
            aashiyana: json["aashiyana"],
            orderQuantity: json["order_quantity"],
        );
    }

    Map<String, dynamic> toJson() => {
        "unique_leads": uniqueLeads,
        "customer_visit": customerVisit,
        "aashiyana": aashiyana,
        "order_quantity": orderQuantity,
    };

    @override
    String toString(){
        return "$uniqueLeads, $customerVisit, $aashiyana, $orderQuantity, ";
    }
}
class TargetSecModel {
    TargetSecModel({
        required this.id,
        required this.employeeId,
        required this.month,
        required this.year,
        required this.uniqueLead,
        required this.customerVisit,
        required this.activityVisit,
        required this.aashiyana,
        required this.orderQuantity,
        required this.status,
        required this.createdBy,
        required this.createdAt,
        required this.updatedAt,
        required this.deletedAt,
    });

    final int? id;
    final int? employeeId;
    final String? month;
    final String? year;
    final int? uniqueLead;
    final int? customerVisit;
    final dynamic activityVisit;
    final int? aashiyana;
    final int? orderQuantity;
    final String? status;
    final dynamic createdBy;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final dynamic deletedAt;

    TargetSecModel copyWith({
        int? id,
        int? employeeId,
        String? month,
        String? year,
        int? uniqueLead,
        int? customerVisit,
        dynamic? activityVisit,
        int? aashiyana,
        int? orderQuantity,
        String? status,
        dynamic? createdBy,
        DateTime? createdAt,
        DateTime? updatedAt,
        dynamic? deletedAt,
    }) {
        return TargetSecModel(
            id: id ?? this.id,
            employeeId: employeeId ?? this.employeeId,
            month: month ?? this.month,
            year: year ?? this.year,
            uniqueLead: uniqueLead ?? this.uniqueLead,
            customerVisit: customerVisit ?? this.customerVisit,
            activityVisit: activityVisit ?? this.activityVisit,
            aashiyana: aashiyana ?? this.aashiyana,
            orderQuantity: orderQuantity ?? this.orderQuantity,
            status: status ?? this.status,
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
            deletedAt: deletedAt ?? this.deletedAt,
        );
    }

    factory TargetSecModel.fromJson(Map<String, dynamic> json){ 
        return TargetSecModel(
            id: json["id"],
            employeeId: json["employee_id"],
            month: json["month"],
            year: json["year"],
            uniqueLead: json["unique_lead"],
            customerVisit: json["customer_visit"],
            activityVisit: json["activity_visit"],
            aashiyana: json["aashiyana"],
            orderQuantity: json["order_quantity"],
            status: json["status"],
            createdBy: json["created_by"],
            createdAt: DateTime.tryParse(json["created_at"] ?? ""),
            updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
            deletedAt: json["deleted_at"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "employee_id": employeeId,
        "month": month,
        "year": year,
        "unique_lead": uniqueLead,
        "customer_visit": customerVisit,
        "activity_visit": activityVisit,
        "aashiyana": aashiyana,
        "order_quantity": orderQuantity,
        "status": status,
        "created_by": createdBy,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
    };

    @override
    String toString(){
        return "$id, $employeeId, $month, $year, $uniqueLead, $customerVisit, $activityVisit, $aashiyana, $orderQuantity, $status, $createdBy, $createdAt, $updatedAt, $deletedAt, ";
    }
}


class Employee {
    Employee({
         this.employeeId,
         this.employeeName,
         this.employeeTypeId,
    });

    final int? employeeId;
    final String? employeeName;
    final int? employeeTypeId;

    Employee copyWith({
        int? employeeId,
        String? employeeName,
        int? employeeTypeId,
    }) {
        return Employee(
            employeeId: employeeId ?? this.employeeId,
            employeeName: employeeName ?? this.employeeName,
            employeeTypeId: employeeTypeId ?? this.employeeTypeId,
        );
    }

    factory Employee.fromJson(Map<String, dynamic> json){ 
        return Employee(
            employeeId: json["employee_id"],
            employeeName: json["employee_name"],
            employeeTypeId: json["employee_type_id"],
        );
    }

    Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "employee_name": employeeName,
        "employee_type_id": employeeTypeId,
    };

    @override
    String toString(){
        return "$employeeId, $employeeName, $employeeTypeId, ";
    }
}
