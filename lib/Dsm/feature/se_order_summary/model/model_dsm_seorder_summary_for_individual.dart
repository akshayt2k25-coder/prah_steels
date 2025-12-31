class Modeldsmseorderreportforindividual {
  Modeldsmseorderreportforindividual({
    this.employee,
    this.orders,
  });

  final Employee? employee;
  final List<Order>? orders;

  Modeldsmseorderreportforindividual copyWith({
    Employee? employee,
    List<Order>? orders,
  }) {
    return Modeldsmseorderreportforindividual(
      employee: employee ?? this.employee,
      orders: orders ?? this.orders,
    );
  }

  factory Modeldsmseorderreportforindividual.fromJson(
      Map<String, dynamic> json) {
    return Modeldsmseorderreportforindividual(
      employee:
          json["employee"] == null ? null : Employee.fromJson(json["employee"]),
      orders: json["orders"] == null
          ? null
          : List<Order>.from(json["orders"]!.map((x) => Order.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "employee": employee?.toJson(),
        "orders": orders?.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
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
    this.totalOrders,
  });

  final int? id;
  final String? name;
  final String? employeeCode;
  final String? email;
  final String? phone;
  final int? totalOrders;

  Employee copyWith({
    int? id,
    String? name,
    String? employeeCode,
    String? email,
    String? phone,
    int? totalOrders,
  }) {
    return Employee(
      id: id ?? this.id,
      name: name ?? this.name,
      employeeCode: employeeCode ?? this.employeeCode,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      totalOrders: totalOrders ?? this.totalOrders,
    );
  }

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json["id"],
      name: json["name"],
      employeeCode: json["employee_code"],
      email: json["email"],
      phone: json["phone"],
      totalOrders: json["total_orders"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "employee_code": employeeCode,
        "email": email,
        "phone": phone,
        "total_orders": totalOrders,
      };

  @override
  String toString() {
    return "$id, $name, $employeeCode, $email, $phone, $totalOrders, ";
  }
}

class Order {
  Order({
    this.orderId,
    this.dealerName,
    this.createdAt,
    this.status,
    this.amount,
  });

  final int? orderId;
  final String? dealerName;
  final String? createdAt;
  final String? status;
  final num? amount;

  Order copyWith({
    int? orderId,
    String? dealerName,
    String? createdAt,
    String? status,
    num? amount,
  }) {
    return Order(
      orderId: orderId ?? this.orderId,
      dealerName: dealerName ?? this.dealerName,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      amount: amount ?? this.amount,
    );
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json["order_id"],
      dealerName: json["dealer_name"],
      createdAt: json["created_at"],
      status: json["status"],
      amount: json["amount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "dealer_name": dealerName,
        "created_at": createdAt,
        "status": status,
        "amount": amount,
      };

  @override
  String toString() {
    return "$orderId, $dealerName, $createdAt, $status, $amount, ";
  }
}
