import 'package:get/get.dart';
import 'package:prabhusteels/common_features/auth/controller/change_password_controller.dart';
import 'package:prabhusteels/common_features/auth/view/change_password.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/home/screens/notification.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_opencase.dart';
import 'package:prabhusteels/Se/feature/travel_claim/views/add_claim.dart';
import 'package:prabhusteels/common_features/auth/view/login_screen.dart';
import 'package:prabhusteels/Se/feature/profile/view/profile_screen.dart';
import 'package:prabhusteels/Se/feature/se_routes/view/todays_route.dart';
import 'package:prabhusteels/Se/feature/create_lead/view/create_lead.dart';
import 'package:prabhusteels/Se/feature/se_routes/view/assignedroutes.dart';
import 'package:prabhusteels/Se/feature/create_lead/view/preview_lead.dart';
import 'package:prabhusteels/common_features/auth/view/reset_password.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/basic_infomation.dart';
import 'package:prabhusteels/Se/feature/profile/view/attendance_summary.dart';
import 'package:prabhusteels/common_features/splash/view/spalsh_screen.dart';
import 'package:prabhusteels/common_features/splash/user_type_choosing.dart';
import 'package:prabhusteels/Se/feature/profile/view/time_tracker_screen.dart';
import 'package:prabhusteels/Se/feature/travel_claim/views/dayend_expense.dart';
import 'package:prabhusteels/Se/feature/home/screens/widget/support_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_detailed_screen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/view/sales_overview.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_detailed_view.dart';
import 'package:prabhusteels/Sm/features/route_reports/view/route_reports.dart';
import 'package:prabhusteels/Dealer/feature/all_order/view/dealer_all_order.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/view/order_request.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/view/credit_notes_view.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/view/payment_history.dart';
import 'package:prabhusteels/common_features/auth/controller/login_controller.dart';
import 'package:prabhusteels/Se/feature/activity/controller/actvitycontroller.dart';
import 'package:prabhusteels/Dealer/feature/profile/view/dealer_profile_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/view/create_order_screen.dart';
import 'package:prabhusteels/Se/feature/home/controller/homeMainController.dart';
import 'package:prabhusteels/Se/feature/profile/controller/timetrack_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_detailed_preview_screen.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/dealer_support_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/view/preview_order_screen.dart';
import 'package:prabhusteels/common_features/auth/controller/reset_controller.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_detailed_view.dart';
import 'package:prabhusteels/common_features/splash/controller/splash_controller.dart';
import 'package:prabhusteels/common_features/splash/controller/profile_controller.dart';
import 'package:prabhusteels/Se/feature/create_order/controller/preview_controller.dart';
import 'package:prabhusteels/Se/feature/activity/controller/view_activityController.dart';
import 'package:prabhusteels/Se/feature/target_achievement/view/target_achievement.dart';
import 'package:prabhusteels/Se/feature/se_routes/controller/today_routescontrolller.dart';
import 'package:prabhusteels/Se/feature/all_order/controller/all_order_controller.dart';
import 'package:prabhusteels/Dealer/feature/all_order/controller/all_order_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/view/dsm_selead_summaryreport.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/home_screen.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/preview_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/create_dealer_visit.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/preview_create_dealer_visit.dart';
import 'package:prabhusteels/Se/feature/home/controller/notification_controller.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_screen_list.dart';
import 'package:prabhusteels/Se/feature/activity/view/preview_activity_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_detailed_preview_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_list_preview_screen.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/lost_lead_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_controller.dart';
import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_detailed_preview_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_preview_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/lost_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_detailed_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/dealer_visit_list_screen.dart';
import 'package:prabhusteels/Aso/features/stock_insight/view/stock_insight_list_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/controller/create_order_controller.dart';
import 'package:prabhusteels/Se/feature/se_routes/controller/assigned_routes_controller.dart';
import 'package:prabhusteels/Se/feature/all_order/controller/all_order_view_controller.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_influencervisit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/create_influencer_visit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/influencer_visit_list_screen.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/dealervisit_list_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/preview_dealer_view_list.dart';
import 'package:prabhusteels/Se/feature/travel_claim/controller/travel_claim_controller.dart';
import 'package:prabhusteels/Se/feature/profile/controller/attendance_summary_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/view/dsm_seorder_summaryreport.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/view/dsm_sesales_summaryreport.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/controler/dealer_home_controller.dart';
import 'package:prabhusteels/Se/feature/target_achievement/controller/target_achievement.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/view/credit_notes_detailedscreen.dart';
import 'package:prabhusteels/Dealer/feature/all_order/view/dealer_all_order_detailedscreen.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/view/outstanding_payment.dart';
import 'package:prabhusteels/Dealer/feature/profile/controller/dealer_profile_controller.dart';
import 'package:prabhusteels/Sm/features/route_reports/view/route_reports_detailedscreen.dart';
import 'package:prabhusteels/Aso/features/stock_insight/controller/stockinsight_controller.dart';
import 'package:prabhusteels/Sm/features/route_reports/controller/route_reports_controller.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/controller/credit_notes_controller.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/view/order_request_detailed_screen.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/view/rsm_selead_overviewreport.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_influencervisit_list.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/view/dsm_seactivity_summaryreport.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/controller/dsm_lead_report_controller.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/view/rsm_seorder_overviewreport.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/controller/dsm_seactivity_summary.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/view/rsm_sesales_overviewreport.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/sales_overview_controller.dart';
import 'package:prabhusteels/Dealer/feature/all_order/controller/all_order_detailed_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/controller/dsm_seorder_summary_controller.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/view/payment_history_detailed_screen.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_list_screen.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/view/sales_target_&_acheivement.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/controller/dsm_selead_individual_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/create_dealer_visit_controller.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/create_Influencer_visit_controller.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/influencervisit_list_controller.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/controller/payment_history_list_controller.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/view/manage_order_approvals_detailedview.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/controller/dealer_order_request_list_controller.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/view/manage_order_approvals_list_screen.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/controller/dealer_order_request_detailed_view.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/view/oustanding_payment_detailed_view.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/controller/rsm_seorder_overviewreport.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/oustanding_payment_detailed_view.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/view/dealer_order_request_detailed_view.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/view/dealer_order_request_list_screen.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/controller/credit_notes_detailed_view_controller.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/controller/payment_history_deatiled_controller.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_controller.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_view_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/controller/dsm_sesales_summaryreport_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/view/dsm_sesales_summaryreport_for_individual.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/view/dsm_seorder_summaryreport_for_individual.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/controller/dealer_order_request_controller.dart';
import 'package:prabhusteels/Sm/features/route_reports/controller/route_reports_detailerscreen_controller.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/controller/dealer_order_request_view_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/view/dsm_seactivity_summaryreport_for_individual.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/view/dsm_selead_summaryreport_for_individual.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/preview_influencer_visit_controller.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/controller/rsm_selead_overviewreport_controller.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/view/rsm_selead_overviewreport_for_individual.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/view/rsm_seorder_overviewreport_for_individual.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_dealer_controller.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_dealer_list_screen.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/controller/rsm_sesales_overviewreport_controller.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/view/rsm_sesales_overviewreport_for_individual.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/controller/manage_order_approvals_controller.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/controller/dealer_outstanding_payment_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/controller/dsm_seorder_summary_for_individual_controller.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/controller/sales_target_&_acheivement_controller.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/controller/manage_order_approvals_detailedview_controller.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/controller/dealer_outstanding_payment_detailed_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/controller/dsm_seactivity_summary_for_individual_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/controller/dsm_sesales_summaryreport_for_individual_controller.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/controller/rsm_selead_overview%20for_individual_controller.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/controller/rsm_sesales_overviewreport_for_individual_controller.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/controller/rsm_seorder_overviewreport_for_individual_controller.dart';

class Routes {
  static var getPages = [
    GetPage(
        name: SplashScreen.routName,
        page: () => SplashScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => SplashController());
          Get.lazyPut(() => ProfileController());
        })),
    GetPage(
      name: UserTypeChoosing.routName,
      page: () => const UserTypeChoosing(),
    ),
    GetPage(
        name: DashboardDealer.routeName,
        page: () => DashboardDealer(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerHomemaincontroller());
          Get.lazyPut(() => DealerProfileController());
        })),
     
    GetPage(
        name: LoginScreen.routeName,
        page: () => LoginScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => LoginController());
          Get.lazyPut(() => ProfileController());
        })),
    GetPage(
        name: ResetPasswordScreen.routName,
        page: () => ResetPasswordScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ResetPassWordController());
        })),
    GetPage(
        name: ProfileScreen.routeName,
        page: () => ProfileScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ProfileController());
        })),
    GetPage(
        name: NotificationScreen.routeName,
        page: () => NotificationScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => NotificationController());
        })),
    GetPage(
        name: HomeScreen.routeName,
        page: () => HomeScreen(),
        binding: BindingsBuilder(() {
          Get.put(Homemaincontroller()); // Always needed
          Get.lazyPut(() => ProfileController());
          Get.lazyPut(() => TimeTrackController());
          Get.lazyPut(() => NotificationController());
        })),
    GetPage(
        name: TimeTrackerScreen.routeName,
        page: () => TimeTrackerScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => TimeTrackController());
        })),
    GetPage(
        name: AttendanceSummaryScreen.routeName,
        page: () => AttendanceSummaryScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => AttendanceSummaryController());
        })),
    GetPage(
        name: DayendExpense.routeName,
        page: () => DayendExpense(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => TravelclaimController());
        })),
    GetPage(
        name: AdddayendScreen.routeName,
        page: () => AdddayendScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => TravelclaimController());
        })),
    GetPage(
        name: SeCreateOrderScreen.routeName,
        page: () => SeCreateOrderScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreateOrderController());
          Get.lazyPut(() => CreateLeadController());
        })),
    GetPage(
        name: AllOrdersDetailedViewScreen.routeName,
        page: () => AllOrdersDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => AllorderViewController());
        })),
    GetPage(
        name: PreviewOrderScreen.routeName,
        page: () => PreviewOrderScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => PreviewController());
        })),
    GetPage(
        name: DealervisitScreen.routeName,
        page: () => DealervisitScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerVisitListController());
        })),
    GetPage(
        name: ChangePassword.routeName,
        page: () => ChangePassword(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ChangePassowordController());
        })),
    GetPage(
        name: CreateDealerVisitScreen.routeName,
        page: () => CreateDealerVisitScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreateDealerVisit_Controller());
          Get.lazyPut(() => CreateLeadController());
        })),
    GetPage(
        name: PreviewDealerVisitListScreen.routeName,
        page: () => PreviewDealerVisitListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => PreviewController());
        })),
    GetPage(
        name: InfluencerVisitScreen.routeName,
        page: () => InfluencerVisitScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => InfluencerVisitListController());
        })),
    GetPage(
        name: PreviewInfluencerVisitListScreen.routeName,
        page: () => PreviewInfluencerVisitListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreateInfluencerVisit_Controller());
        })),
    GetPage(
        name: PreviewInfluencerVisitListOpenScreen.routeName,
        page: () => PreviewInfluencerVisitListOpenScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreateInfluencerVisit_Controller());
        })),
    GetPage(
        name: CreateInfluenceerVisitScreen.routeName,
        page: () => CreateInfluenceerVisitScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreateInfluencerVisit_Controller());
        })),
    GetPage(
        name: PreviewCreateInfluencerVisitScreen.routeName,
        page: () => PreviewCreateInfluencerVisitScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => PreviewCreateInfluencerController());
        })),
    GetPage(
        name: ActivityScreen.routeName,
        page: () => ActivityScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ActivityController());
        })),
    GetPage(
        name: EventTimeDetailedviewScreen.routeName,
        page: () => EventTimeDetailedviewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ViewActivityController());
        })),
    GetPage(
        name: PreviewActivityScreen.routeName,
        page: () => PreviewActivityScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ViewActivityController());
        })),
    GetPage(
        name: CreateLeadScreen.routeName,
        page: () => CreateLeadScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreateLeadController());
        })),
    GetPage(
        name: PreviewLeadScreemn.routeName,
        page: () => PreviewLeadScreemn(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreateLeadController());
        })),
    GetPage(
        name: OpenLeadListScreen.routeName,
        page: () => OpenLeadListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OpenLeadListController());
        })),
    GetPage(
        name: WonLeadListScreen.routeName,
        page: () => WonLeadListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => WonLeadListController());
        })),
    GetPage(
        name: LostLeadListScreen.routeName,
        page: () => LostLeadListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => LostLeadsListController());
        })),
    GetPage(
        name: BasicInfomationScreen.routeName,
        page: () => BasicInfomationScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OpenLeadDeatiledController());
        })),
    GetPage(
        name: OpenLeadDetailedScreen.routeName,
        page: () => OpenLeadDetailedScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OpenLeadDeatiledController());
        })),
    GetPage(
        name: WonLeaddetailedScreen.routeName,
        page: () => WonLeaddetailedScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut<WonLeadController>(
            () => WonLeadController(),
          );
          //   Get.lazyPut(() => WonLeadController());
        })),
    GetPage(
        name: WonleaddetailedpreviewScreen.routeName,
        page: () => WonleaddetailedpreviewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => WonLeadDetailedPreviewController());
        })),
    GetPage(
        name: WonLeadListPreviewScreen.routeName,
        page: () => WonLeadListPreviewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => WonLeadController());
          Get.lazyPut(() => WonLeadListPreviewController());
        })),
    GetPage(
        name: LostLeaddetailedScreen.routeName,
        page: () => LostLeaddetailedScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OpenLeadDeatiledController());
          Get.lazyPut(() => LeadLostController());
        })),
    GetPage(
        name: LostLeaddetailedPreviewScreen.routeName,
        page: () => LostLeaddetailedPreviewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => LeadLostController());
        })),
    GetPage(
        name: TodaysRouteScreen.routeName,
        page: () => TodaysRouteScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => TodayRoutescontrolller());
        })),
    GetPage(
        name: AssignedRoutes.routeName,
        page: () => AssignedRoutes(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => AssignedRoutesController());
          Get.lazyPut(() => ProfileController());
        })),
    GetPage(
        name: AllOdersListScreen.routeName,
        page: () => AllOdersListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => AllorderController());
        })),
    GetPage(
        name: SupportScreen.routeName,
        page: () => SupportScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => AllorderController());
        })),
    GetPage(
        name: SeTargetAchievementScreen.routeName,
        page: () => SeTargetAchievementScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => TargetAchievementController());
        })),
    //Aso
    GetPage(
        name: OutstandingPaymentScreen.routeName,
        page: () => OutstandingPaymentScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OutstandingpaymentController());
        })),
    GetPage(
        name: OutstandingPaymentDealerScreen.routeName,
        page: () => OutstandingPaymentDealerScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OutstandingpaymentDealerController());
        })),
    GetPage(
        name: OutstandingPaymentDetailedViewScreen.routeName,
        page: () => OutstandingPaymentDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OutstandingpaymentdetailedscrrenController());
        })),
    GetPage(
        name: OrderRequestListScreen.routeName,
        page: () => OrderRequestListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => OrderRequestListController());
        })),
    GetPage(
        name: DealerOrderRequestDetailedViewScreen.routeName,
        page: () => DealerOrderRequestDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerOrderRequestDetailedController());
        })),
    GetPage(
        name: StockInsightListScreen.routeName,
        page: () => StockInsightListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => StockinsightController());
        })),
    // GetPage(
    //     name: StockInsightDetailedView.routeName,
    //     page: () => StockInsightDetailedView(),
    //     binding: BindingsBuilder(() {
    //       Get.lazyPut(() => StockinsightdetailedscreenController());
    //     })),
//Dsm
    GetPage(
        name: DsmsealessummaryreportList.routeName,
        page: () => DsmsealessummaryreportList(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DsmSesalesSummaryreportController());
        })),
    GetPage(
        name: Dsmsesalessummaryreportdetailedviewforindividual.routeName,
        page: () => Dsmsesalessummaryreportdetailedviewforindividual(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => SesalesIndividualcontrolller());
        })),
    // GetPage(
    //     name: Dsmsesalessummaryreportdetailedview.routeName,
    //     page: () => Dsmsesalessummaryreportdetailedview(),
    //     binding: BindingsBuilder(() {
    //       Get.lazyPut(() => DsmSesalesSummaryreportController());
    //     })),
//seordersummary
    GetPage(
        name: DsmseordersummaryListScreen.routeName,
        page: () => DsmseordersummaryListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => dsmseordersummarycontrolller());
        })),
    GetPage(
        name: Dsmseordersummarydetailedviewforindividual.routeName,
        page: () => Dsmseordersummarydetailedviewforindividual(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => dsmseordersummaryforindividualcontrolller());
        })),
    // GetPage(
    //     name: DsmseordersummarydetailedScreen.routeName,
    //     page: () => DsmseordersummarydetailedScreen(),
    //     binding: BindingsBuilder(() {
    //       Get.lazyPut(() => dsmseordersummarycontrolller());
    //     })),
    //seleadsummary
    GetPage(
        name: DsmseleadsummaryListScreen.routeName,
        page: () => DsmseleadsummaryListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => dsmsLeadReportcontrolller());
        })),
    GetPage(
        name: Dsmseleadsummarydetailedviewforindividual.routeName,
        page: () => Dsmseleadsummarydetailedviewforindividual(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => dsmseleadsummaryforindividualcontrolller());
        })),
    //seactivitysummary
    GetPage(
        name: DsmseactivitysummaryListScreen.routeName,
        page: () => DsmseactivitysummaryListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => dsmseactivitysummarycontrolller());
        })),
    GetPage(
        name: Dsmseactivitysummarydetailedviewforindividual.routeName,
        page: () => Dsmseactivitysummarydetailedviewforindividual(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => dsmseactivitysummaryforindividualcontrolller());
        })),
//Rsm
    GetPage(
        name: RsmsealessummaryreportList.routeName,
        page: () => RsmsealessummaryreportList(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => Rsmsesalessummarycontrolller());
        })),
    GetPage(
        name: Rsmsesalessummaryreportdetailedviewforindividual.routeName,
        page: () => Rsmsesalessummaryreportdetailedviewforindividual(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => Rsmesalesoverviewreportindividualcontrolller());
        })),
    // GetPage(
    //     name: Rsmsesalessummaryreportdetailedview.routeName,
    //     page: () => Rsmsesalessummaryreportdetailedview(),
    //     binding: BindingsBuilder(() {
    //       Get.lazyPut(() => Rsmsesalessummarycontrolller());
    //     })),
//orderoverview
    GetPage(
        name: RsmseordersummaryListScreen.routeName,
        page: () => RsmseordersummaryListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => Rsmseordersummarycontrolller());
        })),
    GetPage(
        name: Rsmseordersummarydetailedviewforindividual.routeName,
        page: () => Rsmseordersummarydetailedviewforindividual(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => Rsmseordersummaryforindividualcontrolller());
        })),
    // GetPage(
    //     name: RsmseordersummarydetailedScreen.routeName,
    //     page: () => RsmseordersummarydetailedScreen(),
    //     binding: BindingsBuilder(() {
    //       Get.lazyPut(() => Rsmseordersummarycontrolller());
    //     })),
//Leadoverview
    GetPage(
        name: RsmseleadsummaryListScreen.routeName,
        page: () => RsmseleadsummaryListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => RsmseLeadReportcontrolller());
        })),
    GetPage(
        name: Rsmseleadsummarydetailedviewforindividual.routeName,
        page: () => Rsmseleadsummarydetailedviewforindividual(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => Rsmseleadoverviewforindividualcontrolller());
        })),
    //sm
    GetPage(
        name: RoutereportoverviewList.routeName,
        page: () => RoutereportoverviewList(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => Routereportoverviewcontrolller());
        })),

    GetPage(
        name: Routereportoverviewdetailedscreen.routeName,
        page: () => Routereportoverviewdetailedscreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => Routereportoverviewdetailedscreencontrolller());
        })),

    GetPage(
        name: Salestargetandacheivement.routeName,
        page: () => Salestargetandacheivement(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => SalesTargetAchievementController());
        })),
    GetPage(
        name: Manageorderapprovalscreen.routeName,
        page: () => Manageorderapprovalscreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ManageOrderApprovalsController());
        })),
    GetPage(
        name: ManageorderDetailedViewScreen.routeName,
        page: () => ManageorderDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ManageorderapprovalsdetailedViewController());
        })),

    //dealer
    GetPage(
        name: DealerProfileScreen.routeame,
        page: () => DealerProfileScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerProfileController());
        })),
    GetPage(
        name: dealerallorderListScreen.routeName,
        page: () => dealerallorderListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerAllOrderListController());
        })),
    GetPage(
      name: DealerSupportScreen.routeName,
      page: () => DealerSupportScreen(),
    ),
    GetPage(
        name: DealerallorderDetailedViewScreen.routeName,
        page: () => DealerallorderDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerAllOrderViewController());
        })),

    GetPage(
        name: CreditNotesListScreen.routeName,
        page: () => CreditNotesListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreditnoteController());
        })),
    GetPage(
        name: CreditnotesDetailedViewScreen.routeName,
        page: () => CreditnotesDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => CreditnotedetailedviewController());
        })),
    GetPage(
        name: PreviewDealerCreateScreen.routeName,
        page: () => PreviewDealerCreateScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealervisitPreviewController());
        })),
    // GetPage(
    //   name: DealersCreateOrderScreen.routeName,
    //   page: () => DealersCreateOrderScreen(),
    //   // binding: BindingsBuilder(() {
    //   //   Get.lazyPut(() => Salestargetacheivementontrolller());
    //   // })
    // ),
    // GetPage(
    //   name: CreateorderDetailedViewScreen.routeName,
    //   page: () => CreateorderDetailedViewScreen(),
    //   // binding: BindingsBuilder(() {
    //   //   Get.lazyPut(() => Salestargetacheivementontrolller());
    //   // })
    // ),
    GetPage(
        name: PaymenthistoryListScreen.routeName,
        page: () => PaymenthistoryListScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => PaymentHistoryListController());
        })),
    GetPage(
        name: PaymentHistoryDetailedViewScreen.routeName,
        page: () => PaymentHistoryDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => PaymentMentHistoryViewController());
        })),
    GetPage(
        name: DealerappOrderRequestsScreen.routeName,
        page: () => DealerappOrderRequestsScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerappOrderRequestListController());
        })),
    GetPage(
        name: DealerappOrderRequestDetailedViewScreen.routeName,
        page: () => DealerappOrderRequestDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealersOrderRequestDetailedScreenController());
        })),
    GetPage(
        name: DealerOutstandingPaymentAsoMAinScreen.routeName,
        page: () => DealerOutstandingPaymentAsoMAinScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerOutstandingpaymentController());
        })),
    GetPage(
        name: DealerOutstandingPaymentDetailedViewScreen.routeName,
        page: () => DealerOutstandingPaymentDetailedViewScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => DealerOutstandingPaymentDetailedScreenController());
        })),
    GetPage(
        name: SalesOverview.routeName,
        page: () => SalesOverview(),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => SalesOverviewController());
        })),

    //  GetPage(
    // name: PaymentPage.routeName,
    // page: () => PaymentPage(),
    // binding: BindingsBuilder(() {
    //   Get.lazyPut(() => PaymentController());
    // })),
    // GetPage(
    //   name: ExecutionMarketingViewScreen.routeName,
    //   page: () => const ExecutionMarketingViewScreen(),
    // ),
    // GetPage(
    //   name: StockReportAsoScreen.routeName,
    //   page: () => StockReportAsoScreen(),
    // ),
    // GetPage(
    //   name: SalesPerfomanceList.routeName,
    //   page: () => const SalesPerfomanceList(),
    // ),
    // GetPage(
    //   name: DetailedSalesPerfomance.routeName,
    //   page: () => const DetailedSalesPerfomance(),
    // ),
    // GetPage(
    //   name: TotalSalesList.routeName,
    //   page: () => const TotalSalesList(),
    // ),
    // GetPage(
    //   name: TotaleSalesDetailedView.routeNam,
    //   page: () => TotaleSalesDetailedView(),
    // ),
    // GetPage(
    //   name: TotalLeadList.routeName,
    //   page: () => TotalLeadList(),
    // ),
  ];
}
