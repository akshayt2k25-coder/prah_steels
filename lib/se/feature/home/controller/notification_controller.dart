import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/oustanding_payment_detailed_view.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_dealer_list_screen.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/se_routes/view/assignedroutes.dart';
import 'package:prabhusteels/Se/feature/home/model/model_notifications.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_detailed_view.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_detailed_view.dart';
import 'package:prabhusteels/Se/feature/target_achievement/view/target_achievement.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_detailed_screen.dart';

class NotificationController extends GetxController {
  late final _repository = Repository();
  var modelnotication = Rxn<ModelNotification>();
  RxList<NotificationModel> notificationList = <NotificationModel>[].obs;

  @override
  void onInit() {
    getNotificationList();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getNotificationList();
  }

  @override
  void onClose() {
    super.onClose();
    Get.delete<NotificationController>();
  }

  void getNotificationList() async {
    try {
      debugPrint("calling notification");
      var response = await _repository.getNotificationList();
      debugPrint("notification response ${response}");
      notificationList.value.clear();
      modelnotication.value = response;
      notificationList.value = response.notifications ?? [];
    } catch (e) {
      print("The error is $e");
    } finally {}
  }

  Future<void> handleNotificationTap(NotificationModel notification) async {
    int index = notificationList.indexWhere((e) => e.id == notification.id);

    if (index != -1 && notificationList[index].isRead != true) {
      // Mark as read
      notificationList[index] = notificationList[index].copyWith(isRead: true);
      notificationList.refresh();

      // 🔴 UPDATE UNREAD COUNT
      final current = modelnotication.value;
      if (current != null && (current.unreadCount ?? 0) > 0) {
        modelnotication.value = current.copyWith(
          unreadCount: (current.unreadCount ?? 0) - 1,
        );
      }
    }

    onNotificationClick(notification);
  }

  void onNotificationClick(NotificationModel notification) {
    final type = notification.type;
    final id = notification.id;
    final orderid = notification.orderid;

    switch (type) {
      case 'orders':
        Get.toNamed(AllOrdersDetailedViewScreen.routeName,
            arguments: {"order_id": id.toString()});
        break;
      case 'rescheduled_routes':
        Get.toNamed(AssignedRoutes.routeName);
        break;
      case 'activities':
        Get.toNamed(EventTimeDetailedviewScreen.routeName, arguments: {
          "id": id.toString(),
        });
        break;
      case 'targets':
        Get.toNamed(SeTargetAchievementScreen.routeName);
        break;
      case 'leads':
        Get.toNamed(OpenLeadDetailedScreen.routeName,
            arguments: {"id": id.toString(), "name": ""});
        break;
      case 'followups':
        Get.toNamed('/followups', arguments: {'followup_id': id});
        break;
      case 'meetings':
        Get.toNamed('/meetings', arguments: {'meeting_id': id});
        break;
      case 'visits':
        Get.toNamed('/visits', arguments: {'visit_id': id});
        break;
      case 'commitments':
        Get.toNamed(OutstandingPaymentDetailedViewScreen.routeName,
            arguments: {"order_id": orderid});
        break;

      default:
    }
  }
}
