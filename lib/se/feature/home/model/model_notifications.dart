class ModelNotification {
  ModelNotification({
    this.notifications,
    this.unreadCount,
  });

  final List<NotificationModel>? notifications;
  final int? unreadCount;

  factory ModelNotification.fromJson(Map<String, dynamic> json) {
    return ModelNotification(
      notifications: json["notifications"] == null
          ? null
          : List<NotificationModel>.from(
              json["notifications"].map((x) => NotificationModel.fromJson(x))),
      unreadCount: json["unread_count"],
    );
  }

  ModelNotification copyWith({
    List<NotificationModel>? notifications,
    int? unreadCount,
  }) {
    return ModelNotification(
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}

class NotificationModel {
  NotificationModel({
    this.type,
    this.id,
    this.orderid,
    this.notificationMessage,
    this.notificationStatus,
    this.isRead,
    this.readClass,
    this.date,
    this.time,
  });

  final String? type;
  final int? id;
  final String? orderid;
  final String? notificationMessage;
  final String? notificationStatus;
  final bool? isRead;
  final String? readClass;
  final String? date;
  final String? time;

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      type: json["type"],
      id: json["id"],
      orderid: json["order_id"],
      notificationMessage: json["notification_message"],
      notificationStatus: json["notification_status"],
      isRead: json["is_read"],
      readClass: json["read_class"],
      date: json["date"],
      time: json["time"],
    );
  }

  NotificationModel copyWith({
    String? type,
    int? id,
    String? notificationMessage,
    String? notificationStatus,
    bool? isRead,
    String? readClass,
    String? date,
    String? time,
  }) {
    return NotificationModel(
      type: type ?? this.type,
      id: id ?? this.id,
      notificationMessage: notificationMessage ?? this.notificationMessage,
      notificationStatus: notificationStatus ?? this.notificationStatus,
      isRead: isRead ?? this.isRead,
      readClass: readClass ?? this.readClass,
      date: date ?? this.date,
      time: time ?? this.time,
    );
  }
}
