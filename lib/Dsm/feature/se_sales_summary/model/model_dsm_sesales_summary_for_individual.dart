class Modeldsmsalessummaryforindividual {
    Modeldsmsalessummaryforindividual({
         this.employee,
         this.orders,
    });

    final Employee? employee;
    final List<Order>? orders;

    Modeldsmsalessummaryforindividual copyWith({
        Employee? employee,
        List<Order>? orders,
    }) {
        return Modeldsmsalessummaryforindividual(
            employee: employee ?? this.employee,
            orders: orders ?? this.orders,
        );
    }

    factory Modeldsmsalessummaryforindividual.fromJson(Map<String, dynamic> json){ 
        return Modeldsmsalessummaryforindividual(
            employee: json["employee_details"] == null ? null : Employee.fromJson(json["employee_details"]),
            orders: json["orders"] == null ? [] : List<Order>.from(json["orders"]!.map((x) => Order.fromJson(x))),
        );
    }

    Map<String, dynamic> toJson() => {
        "employee_details": employee?.toJson(),
        "orders": orders?.map((x) => x.toJson()).toList(),
    };

    @override
    String toString(){
        return "$employee, $orders, ";
    }
}

class Employee {
    Employee({
         this.id,
         this.name,
         this.employeeCode,
         this.email,
         this.phone,
         this.totalSalesAmount,
    });

    final int? id;
    final String? name;
    final String? employeeCode;
    final String? email;
    final String? phone;
    final num? totalSalesAmount;

    Employee copyWith({
        int? id,
        String? name,
        String? employeeCode,
        String? email,
        String? phone,
        num? totalSalesAmount,
    }) {
        return Employee(
            id: id ?? this.id,
            name: name ?? this.name,
            employeeCode: employeeCode ?? this.employeeCode,
            email: email ?? this.email,
            phone: phone ?? this.phone,
            totalSalesAmount: totalSalesAmount ?? this.totalSalesAmount,
        );
    }

    factory Employee.fromJson(Map<String, dynamic> json){ 
        return Employee(
            id: json["employee_id"],
            name: json["employee_name"],
            employeeCode: json["employee_code"],
            email: json["email"],
            phone: json["phone"],
            totalSalesAmount: json["total_sales_amount"],
        );
    }

    Map<String, dynamic> toJson() => {
        "employee_id": id,
        "employee_name": name,
        "employee_code": employeeCode,
        "email": email,
        "phone": phone,
        "total_sales_amount": totalSalesAmount,
    };

    @override
    String toString(){
        return "$id, $name, $employeeCode, $email, $phone, $totalSalesAmount, ";
    }
}

class Order {
    Order({
         this.orderId,
         this.dealerName,
         this.createdAt,
         this.status,
         this.invoiceTotal,
    });

    final int? orderId;
    final String? dealerName;
    final String? createdAt;
    final String? status;
    final num? invoiceTotal;

    Order copyWith({
        int? orderId,
        String? dealerName,
        String? createdAt,
        String? status,
        num? invoiceTotal,
    }) {
        return Order(
            orderId: orderId ?? this.orderId,
            dealerName: dealerName ?? this.dealerName,
            createdAt: createdAt ?? this.createdAt,
            status: status ?? this.status,
            invoiceTotal: invoiceTotal ?? this.invoiceTotal,
        );
    }

    factory Order.fromJson(Map<String, dynamic> json){ 
        return Order(
            orderId: json["order_id"],
            dealerName: json["dealer_name"],
            createdAt: json["created_at"],
            status: json["status"],
            invoiceTotal: json["invoice_total"],
        );
    }

    Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "dealer_name": dealerName,
        "created_at": createdAt,
        "status": status,
        "invoice_total": invoiceTotal,
    };

    @override
    String toString(){
        return "$orderId, $dealerName, $createdAt, $status, $invoiceTotal, ";
    }
}
