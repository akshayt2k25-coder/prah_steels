import 'dart:io';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:prabhusteels/Se/feature/all_lead/controller/lost_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/roun_icon_widget.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Se/feature/create_lead/view/create_lead.dart';
import 'package:prabhusteels/Se/feature/home/screens/notification.dart';
import 'package:prabhusteels/Se/feature/se_routes/view/todays_route.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/Sm/features/route_reports/view/route_reports.dart';
import 'package:prabhusteels/Se/feature/home/screens/widget/drawer_screen.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_list_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/view/create_order_screen.dart';
import 'package:prabhusteels/Se/feature/home/controller/homeMainController.dart';
import 'package:prabhusteels/Sm/features/sales_overview/view/sales_overview.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_list_screen.dart';
import 'package:prabhusteels/Se/feature/all_order/controller/all_order_controller.dart';
import 'package:prabhusteels/Se/feature/home/controller/notification_controller.dart';
import 'package:prabhusteels/Se/feature/target_achievement/view/target_achievement.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/dealer_visit_list_screen.dart';
import 'package:prabhusteels/common_features/splash/controller/profile_controller.dart';
import 'package:prabhusteels/Se/feature/create_order/controller/create_order_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/view/dsm_selead_summaryreport.dart';
import 'package:prabhusteels/Se/feature/home/screens/widget/key_perfomance_matrix_card.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/view/dsm_seorder_summaryreport.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/view/dsm_sesales_summaryreport.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/influencer_visit_list_screen.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/view/rsm_selead_overviewreport.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/view/dsm_seactivity_summaryreport.dart';
import 'package:prabhusteels/Rsm/feature/order_overview_report/view/rsm_seorder_overviewreport.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/view/rsm_sesales_overviewreport.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_list_screen.dart';
import 'package:prabhusteels/Se/feature/home/screens/widget/key_perfomance_matrix_card_without_value.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/view/dealer_order_request_list_screen.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/view/manage_order_approvals_list_screen.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/view/sales_target_&_acheivement.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  static const routeName = "/home";
  late final _profileConroller = Get.find<ProfileController>();
  late final _homeController = Get.find<Homemaincontroller>();
  late final _notificationController = Get.find<NotificationController>();
  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return WillPopScope(
        onWillPop: () async {
          exit(0);
          return true;
        },
        child: Scaffold(
          backgroundColor: AppColors.white,
          key: scaffoldKey,
          drawer: SeDrawer(),
          body: SafeArea(
            child: ScrollConfiguration(
              behavior: NoGlowScrollBehavior(),
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        homeAppBAr(scaffoldKey),
                        // SizedBox(
                        //   height: 40,
                        //   child: ListView.separated(
                        //     scrollDirection: Axis.horizontal,
                        //     separatorBuilder:
                        //         (BuildContext context, int index) {
                        //       return SizedBox(
                        //         width: 10,
                        //       );
                        //     },
                        //     itemCount: _homeController.productTypeList.length,
                        //     itemBuilder: (BuildContext context, int index) {
                        //       return Obx(() {
                        //         return FilterButton(
                        //             text: _homeController.productTypeList
                        //                 .value[index].displayName,
                        //             onTap: () {
                        //               _homeController.selectProductType(
                        //                   _homeController
                        //                       .productTypeList[index]);
                        //             },
                        //             backgroundColor: _homeController
                        //                         .selecytedProduct.value ==
                        //                     _homeController
                        //                         .productTypeList[index]
                        //                 ? AppColors.secondaryThem
                        //                 : AppColors.primary,
                        //             textStyle: TextStyle(
                        //                 color: _homeController
                        //                             .selecytedProduct.value ==
                        //                         _homeController
                        //                             .productTypeList[index]
                        //                     ? AppColors.white
                        //                     : AppColors.secondary));
                        //       });
                        //     },
                        //   ),
                        // ),
                        gap2,
                        Obx(() {
                          return AppTexts.heading(
                            "Welcome ${_profileConroller.user.value.name} to your Dashboard",
                          );
                        }),
                        gap2,
                        // CustomOrdersCard(
                        //   orderName: "All Orders",
                        //   imagePath: "lib/Se/asset/cartIon.png",
                        //   color: AppColors.brown,
                        //   onTap: () {
                        //     Get.toNamed(PaymentPage.routeName);
                        //   },
                        // ),
                        textField(onTAp: () {
                          if (Get.isRegistered<AllorderController>()) {
                            Get.delete<AllorderController>();
                          }
                          Get.toNamed(AllOdersListScreen.routeName,
                              arguments: {"search": true});
                        }),
                        gap2,
                        if (Variables.chooseType == "SE" ||
                            Variables.chooseType == "ASO") ...[
                          AppTexts.heading("Today's Route"),
                          gap2,
                          todaysRouteSec(context),
                        ],
                        Variables.chooseType != "SE"
                            ? orderSec()
                            : SizedBox.shrink(),
                        gap2,
                        if (Variables.chooseType == "SE" ||
                            Variables.chooseType == "ASO" ||
                            Variables.chooseType == "DSM" ||
                            Variables.chooseType == "RSM") ...[
                          AppTexts.heading(
                            "Visit Summary",
                          ),
                          gap2,
                          Row(
                            children: [
                              Expanded(
                                child: BorderedTextArrowButton(
                                  bordercolor: AppColors.primary,
                                  heading: "Influencer Visit",
                                  textcolor:
                                      const Color.fromRGBO(51, 53, 51, 1),
                                  color: AppColors.lightvoilet,
                                  arrowcolor: AppColors.secondary,
                                  onTAp: () {
                                    Get.toNamed(
                                        InfluencerVisitScreen.routeName);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 10.h,
                              ),
                              Expanded(
                                child: BorderedTextArrowButton(
                                  bordercolor: AppColors.primary,
                                  heading: "Dealer Visit",
                                  textcolor: AppColors.secondary,
                                  color: AppColors.lightvoilet,
                                  arrowcolor: AppColors.secondary,
                                  onTAp: () {
                                    Get.toNamed(DealervisitScreen.routeName);
                                  },
                                ),
                              ),
                            ],
                          ),
                          gap2,
                        ],
                        AppTexts.heading(
                          "Want to Add or Review Leads ?",
                        ),
                        gap2,
                        AppTexts.fw4fz4(
                          "Effortlessly track, manage, and follow up on all your leads.",
                        ),
                        gap2,
                        Row(
                          children: [
                            Expanded(
                              child: BorderedTextArrowButton(
                                color: AppColors.primary,
                                heading: "Create Lead",
                                onTAp: () {
                                  if (Get.isRegistered<
                                      CreateLeadController>()) {
                                    Get.delete<CreateLeadController>(
                                        force: true); // Remove old instance
                                  }
                                  Get.toNamed(CreateLeadScreen.routeName);
                                },
                              ),
                            ),
                            SizedBox(
                              width: 16.w,
                            ),
                            Expanded(
                              child: BorderedTextArrowButton(
                                heading: "Lead Open",
                                onTAp: () {
                                  if (Get.isRegistered<
                                      OpenLeadListController>()) {
                                    Get.delete<OpenLeadListController>(
                                        force: true);
                                  }
                                  Get.toNamed(OpenLeadListScreen.routeName,
                                      arguments: {"type": "Opened"});
                                },
                              ),
                            )
                          ],
                        ),
                        gap2,
                        Row(
                          children: [
                            Expanded(
                              child: BorderedTextArrowButton(
                                heading: "Lead Won",
                                onTAp: () {
                                  if (Get.isRegistered<
                                      WonLeadListController>()) {
                                    Get.delete<WonLeadListController>(
                                        force: true);
                                  }
                                  Get.toNamed(WonLeadListScreen.routeName,
                                      arguments: {"type": "Won"});
                                },
                              ),
                            ),
                            SizedBox(
                              width: 20.w,
                            ),
                            Expanded(
                              child: BorderedTextArrowButton(
                                heading: "Lead Lost",
                                onTAp: () {
                                  if (Get.isRegistered<
                                      LostLeadsListController>()) {
                                    Get.delete<LostLeadsListController>(
                                        force: true);
                                  }
                                  Get.toNamed(LostLeadListScreen.routeName,
                                      arguments: {"type": "Lost"});
                                },
                              ),
                            )
                          ],
                        ),
                        gap2,
                        if (Variables.chooseType == "ASO") ...[
                          AppTexts.heading("Orders and Payments"),
                          gap2,
                          Row(
                            children: [
                              Expanded(
                                child: CustomOrdersCard(
                                  orderName: "Order Requests",
                                  imagePath: "asset/Orderrequest.png",
                                  height: 130,
                                  isShadow: true,
                                  color: AppColors.blue,
                                  onTap: () {
                                    Get.toNamed(
                                        OrderRequestListScreen.routeName);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: CustomOrdersCard(
                                  orderName: "Oustanding Payments",
                                  imagePath: "asset/Outstandingpayment.png",
                                  height: 130,
                                  color: Colors.red,
                                  isShadow: true,
                                  onTap: () {
                                    Get.toNamed(
                                        OutstandingPaymentScreen.routeName);
                                  },
                                ),
                              ),
                            ],
                          ),
                          gap2,
                          // Row(
                          //   children: [
                          //     CustomOrdersCard(
                          //       imagePath: "lib/Se/asset/stock_overview.png",
                          //       height: 105,
                          //       isShadow: false,
                          //       color: AppColors.white,
                          //       onTap: () {
                          //         Get.toNamed(StockOverViewListingScreen.routeName);
                          //       },
                          //       orderName: "Stock Overview",
                          //     ),
                          //     SizedBox(
                          //       width: 16.w,
                          //     ),
                          //     CustomOrdersCard(
                          //       height: 105,
                          //       isShadow: false,
                          //       imagePath: "lib/Se/asset/check_credit_limit.png",
                          //       color: AppColors.white,
                          //       orderName: "Check Credit Limit",
                          //       onTap: () {
                          //         Get.toNamed(CheckCreditLimitScreen.routeName);
                          //       },
                          //     ),
                          //   ],
                          // ),
                          // gap2,
                        ],
                        if (Variables.chooseType == "DSM") ...[
                          AppTexts.heading("Perfomance Metrics"),
                          gap2,
                          Row(
                            children: [
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  name: " Sales Summary",
                                  backgroundClr:
                                      Color(0xffFFCFD2).withOpacity(.45),
                                  valueColor: AppColors.green,
                                  value: "",
                                  //   "$rupee ${_homeController.dataModelSeSaleSummary.value.totalSalesForPeriod?.toStringAsFixed(4)}",
                                  onTap: () {
                                    Get.toNamed(
                                        DsmsealessummaryreportList.routeName);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  backgroundClr:
                                      Color(0xff8EECF5).withOpacity(.45),
                                  height: 100.h,
                                  name: "Orders Summary",
                                  value: "",
                                  //  "${_homeController.dsmseorderreport.value.totalOrdersForPeriod ?? 0}",
                                  onTap: () {
                                    Get.toNamed(
                                        DsmseordersummaryListScreen.routeName);
                                  },
                                ),
                              ),
                            ],
                          ),
                          gap2,
                          Row(
                            children: [
                              Expanded(
                                child: Obx(() {
                                  return KeyPerfomanceMatrixCard(
                                    name: "Lead Summary",
                                    height: 100.h,
                                    backgroundClr:
                                        Color(0xffCFBAF0).withOpacity(.45),
                                    value: ((_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.won ??
                                                    0) +
                                                (_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.lost ??
                                                    0) +
                                                (_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.opened ??
                                                    0))
                                            .toString() ??
                                        "",
                                    onTap: () {
                                      Get.toNamed(
                                          DsmseleadsummaryListScreen.routeName);
                                    },
                                  );
                                }),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  name: "SE Actviities Summary",
                                  height: 100.h,
                                  value: "",
                                  //  "${_homeController.dsmseactivityreport.value.totalActivitiesForPeriod ?? 0}",
                                  backgroundClr:
                                      Color(0xffB9FBC0).withOpacity(.45),
                                  onTap: () {
                                    Get.toNamed(DsmseactivitysummaryListScreen
                                        .routeName);
                                  },
                                ),
                              ),
                            ],
                          ),
                          gap2,
                          AppTexts.Subheading(
                            "Manage and follow up on all your outstanding payment history",
                          ),
                          gap2,
                          CustomOrdersCard(
                            imagePath: "lib/Se/asset/rouncrossGreen.png",
                            color: Color(0xffF67F1626).withOpacity(.15),
                            height: 85.h,
                            onTap: () {
                              Get.toNamed(OutstandingPaymentScreen.routeName);
                            },
                            orderName: "Outstanding Payments",
                          ),
                          gap2,
                          AppTexts.Subheading("Route Summary"),
                          gap2,
                          BorderedTextArrowButton(
                            bordercolor: AppColors.primary,
                            heading: "Route Reports Overview",
                            textcolor: AppColors.secondary,
                            color: AppColors.primary,
                            arrowcolor: AppColors.secondary,
                            onTAp: () {
                              Get.toNamed(RoutereportoverviewList.routeName);
                            },
                          ),
                          gap1,
                        ],
                        if (Variables.chooseType == "RSM") ...[
                          AppTexts.heading("Perfomance Metrics"),
                          gap2,
                          Row(
                            children: [
                              gap2,
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  name: "Sales Overview Report",
                                  backgroundClr:
                                      Color(0xffFFCFD2).withOpacity(.45),
                                  valueColor: AppColors.green,
                                  value: "",
                                  //      "$rupee ${_homeController.dataModelSeSaleSummary.value.totalSalesForPeriod ?? "0"}" ?? "0",
                                  onTap: () {
                                    Get.toNamed(
                                        RsmsealessummaryreportList.routeName);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  backgroundClr:
                                      Color(0xff8EECF5).withOpacity(.45),
                                  name: "Orders Overview Report",
                                  value: "",
                                  // "${_homeController.dsmseorderreport.value.totalOrdersForPeriod ?? 0}" ??
                                  //     "0",
                                  onTap: () {
                                    Get.toNamed(
                                        RsmseordersummaryListScreen.routeName);
                                  },
                                ),
                              ),
                            ],
                          ),
                          gap2,
                          Row(
                            children: [
                              Expanded(
                                child: Obx(() {
                                  return KeyPerfomanceMatrixCard(
                                    name: "Lead Overview Report",
                                    backgroundClr:
                                        Color(0xffCFBAF0).withOpacity(.45),
                                    value: ((_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.won ??
                                                    0) +
                                                (_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.lost ??
                                                    0) +
                                                (_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.opened ??
                                                    0))
                                            .toString() ??
                                        "",
                                    onTap: () {
                                      Get.toNamed(
                                          RsmseleadsummaryListScreen.routeName);
                                    },
                                  );
                                }),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: Obx(() {
                                  return KeyPerfomanceMatrixCard(
                                    name: "Outstanding Payments",
                                    value: (_homeController
                                                .outstandingpaymentList
                                                .length ??
                                            0)
                                        .toString(),
                                    backgroundClr:
                                        Color(0xffB9FBC0).withOpacity(.45),
                                    onTap: () {
                                      Get.toNamed(
                                          OutstandingPaymentScreen.routeName);
                                    },
                                  );
                                }),
                              ),
                            ],
                          ),
                          gap2,
                          AppTexts.Subheading("Route Summary"),
                          gap2,
                          BorderedTextArrowButton(
                            bordercolor: AppColors.primary,
                            heading: "Route Reports Overview",
                            textcolor: AppColors.secondary,
                            color: AppColors.primary,
                            arrowcolor: AppColors.secondary,
                            onTAp: () {
                              Get.toNamed(RoutereportoverviewList.routeName);
                            },
                          ),
                          gap1,
                        ],
                        if (Variables.chooseType == "SM") ...[
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 65.h,
                                  padding: EdgeInsets.symmetric(horizontal: 16),
                                  decoration: BoxDecoration(
                                    color: Color(0xffC7B3EB),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      Get.toNamed(SalesOverview.routeName);
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Sales Overview",
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.secondary,
                                          ),
                                        ),
                                        Icon(
                                          Icons.arrow_forward,
                                          size: 20,
                                          color: AppColors.secondary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          gap2,
                          AppTexts.heading("DSM & RSM Perfomance Metrics"),
                          gap2,
                          Row(
                            children: [
                              gap2,
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  name: "Sales Overview Report",
                                  backgroundClr:
                                      Color(0xffFFCFD2).withOpacity(.45),
                                  valueColor: AppColors.green,
                                  value: "",
                                  // "$rupee ${_homeController.dataModelSeSaleSummary.value.totalSalesForPeriod ?? "0"}" ??
                                  //     "0",
                                  onTap: () {
                                    Get.toNamed(
                                        RsmsealessummaryreportList.routeName);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  backgroundClr:
                                      Color(0xff8EECF5).withOpacity(.45),
                                  name: "Orders Overview Report",
                                  value: "",
                                  // "${_homeController.dsmseorderreport.value.totalOrdersForPeriod ?? 0}" ??
                                  //     "0",
                                  onTap: () {
                                    Get.toNamed(
                                        RsmseordersummaryListScreen.routeName);
                                  },
                                ),
                              ),
                            ],
                          ),
                          gap2,
                          Row(
                            children: [
                              Expanded(
                                child: Obx(() {
                                  return KeyPerfomanceMatrixCard(
                                    name: "Lead Overview Report",
                                    backgroundClr:
                                        Color(0xffCFBAF0).withOpacity(.45),
                                    value: ((_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.won ??
                                                    0) +
                                                (_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.lost ??
                                                    0) +
                                                (_homeController
                                                        .leadReportList
                                                        .value
                                                        .totalLeadsForPeriod
                                                        ?.opened ??
                                                    0))
                                            .toString() ??
                                        "",
                                    onTap: () {
                                      Get.toNamed(
                                          RsmseleadsummaryListScreen.routeName);
                                    },
                                  );
                                }),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: Obx(() {
                                  return KeyPerfomanceMatrixCard(
                                    name: "Outstanding Payments",
                                    value: (_homeController
                                                .outstandingpaymentList
                                                .length ??
                                            0)
                                        .toString(),
                                    backgroundClr:
                                        Color(0xffB9FBC0).withOpacity(.45),
                                    onTap: () {
                                      Get.toNamed(
                                          OutstandingPaymentScreen.routeName);
                                    },
                                  );
                                }),
                              ),
                            ],
                          ),
                          gap2,
                          gap2,
                          AppTexts.heading("Manage Order Approvals"),
                          gap2,
                          Row(
                            children: [
                              Expanded(
                                child: CustomOrdersCardarrow(
                                  orderName: "Manage Order Approvals",
                                  imagePath: "asset/manage_orderapprovals.png",
                                  color: AppColors.red,
                                  onTap: () {
                                    Get.toNamed(
                                        Manageorderapprovalscreen.routeName);
                                  },
                                ),
                              ),
                            ],
                          ),
                          gap2,
                          AppTexts.heading("Route & Target Summary"),
                          gap2,
                          Row(
                            children: [
                              gap2,
                              Expanded(
                                child: KeyPerfomanceMatrixCardWithoutValue(
                                  name: "Route Reports Overview",
                                  height: 105,
                                  backgroundClr: AppColors.primary,
                                  valueColor: AppColors.black,
                                  onTap: () {
                                    Get.toNamed(
                                        RoutereportoverviewList.routeName);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: KeyPerfomanceMatrixCardWithoutValue(
                                  height: 105,
                                  backgroundClr: AppColors.primary,
                                  name: "Sales Targets Overview",
                                  valueColor: AppColors.white,
                                  onTap: () {
                                    Get.toNamed(
                                        Salestargetandacheivement.routeName);
                                  },
                                ),
                              )
                            ],
                          ),
                          gap2,
                        ],
                        //  if (Variables.chooseType != "SM") ...[
                        AppTexts.Subheading(
                          "Where Do You Stand on Your Targets ?",
                        ),
                        gap2,
                        Row(
                          children: [
                            Expanded(
                              child: BorderedTextArrowButton(
                                bordercolor: AppColors.primary,
                                heading: "My Targets",
                                textcolor: AppColors.secondary,
                                color: AppColors.primary,
                                arrowcolor: AppColors.secondary,
                                onTAp: () {
                                  Get.toNamed(
                                      SeTargetAchievementScreen.routeName);
                                },
                              ),
                            ),
                          ],
                        ),
                        //  ],
                        gap2,
                        // Row(
                        //   children: [
                        //     Spacer(),
                        //     TextButton(
                        //         onPressed: () {
                        //           Get.toNamed(DsmSalesPerfomanceList.routeName);
                        //         },
                        //         child: AppTexts.fw4fz4("See All",
                        //             color: AppColors.secondaryLightText))
                        //   ],
                        // ),
                        //  tagetAchievemneSec(context),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: BorderedTextArrowButton(
                        //         heading: "All Lead",
                        //         onTAp: () {
                        //           Get.toNamed(AllLeadsScreen.routeName,
                        //               arguments: {"type": "All"});
                        //         },
                        //       ),
                        //     )
                        //   ],
                        // ),
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: BorderedTextArrowButton(
                        //         heading: "Manage leads",
                        //         color: AppColors.secondaryThem,
                        //         onTAp: () {
                        //           Get.toNamed(ManageleadsScreen.routeName);
                        //           // Get.toNamed(AllLeadsScreen.routeName,
                        //           //     arguments: {"type": "Follow Up"});
                        //           // Get.toNamed(ListLeadsScreen.routeName);
                        //         },
                        //       ),
                        //     ),

                        // Expanded(
                        //   child: BorderedTextArrowButton(
                        //     heading: "Converted",
                        //     onTAp: () {
                        //       Get.toNamed(AllLeadsScreen.routeName,
                        //           arguments: {"type": "Converted"});
                        //       Get.to(ListLeads1Screen());
                        //     },
                        //   ),
                        // )
                        // ],
                        //),
                      ]
                      // if (Variables.chooseType == "RSM" ||
                      //     Variables.chooseType == "SM") ...[
                      // AppTexts.semiboldMediumHeading(
                      //     "Key Performance Metrics",
                      //     fontSize: 18.sp),
                      // gap2,
                      // Row(
                      //   children: [
                      //     Expanded(
                      //       child: KeyPerfomanceMatrixCard(
                      //         name: "Total Sales",
                      //         onTap: () {
                      //           Get.toNamed(TotalSalesList.routeName);
                      //         },
                      //         valueColor: AppColors.green,
                      //         value: "$rupee 34,000,00.00",
                      //       ),
                      //     ),
                      //     SizedBox(
                      //       width: AppSpacings.marginWidth,
                      //     ),
                      //     Expanded(
                      //       child: KeyPerfomanceMatrixCard(
                      //         name: "Total Leads",
                      //         onTap: () {
                      //           Get.toNamed(TotalLeadList.routeName);
                      //         },
                      //         value: "55",
                      //       ),
                      //     ),
                      //   ],
                      // ),

                      // Row(
                      //   children: [
                      //     CurvedDropdown(
                      //       selectedValue: "Dealer",
                      //       onChange: () {},
                      //     ),
                      //   ],
                      // ),

                      // Container(
                      //   // height: 190.h,
                      //   width: MediaQuery.of(context).size.width,
                      //   decoration: BoxDecoration(
                      //       gradient: const LinearGradient(
                      //         colors: [
                      //           Color(0xFF43C6AC),
                      //           Color(0xFF87DBAD),
                      //           Color(0xFFA7E6AD),
                      //           Color.fromARGB(255, 238, 247, 232),
                      //           Color(0xFFF8FFAE),
                      //         ],
                      //         begin: Alignment.bottomLeft,
                      //         end: Alignment.bottomRight,
                      //         // stops: [0.0, 0.3, 0.5,.6, 4.0]
                      //       ),
                      //       borderRadius: BorderRadius.circular(8.r)),
                      //   padding: EdgeInsets.symmetric(
                      //       vertical: 10.h, horizontal: 15.w),
                      //   child: Column(
                      //     children: [
                      //       gap2,
                      // Row(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Expanded(
                      //       child: Column(
                      //         children: [
                      //           rowTextsCommon("ABC0987", "January",
                      //               leftTextStyle: AppTextStyles
                      //                   .leftRowTextCommon
                      //                   .copyWith(
                      //                       fontSize: 14.sp,
                      //                       fontWeight: FontWeight.w500,
                      //                       color: AppColors.secondary),
                      //               rightTextStyle: AppTextStyles
                      //                   .leftRowTextCommon
                      //                   .copyWith(
                      //                       fontSize: 14.sp,
                      //                       fontWeight: FontWeight.w500,
                      //                       color:
                      //                           AppColors.secondary)),
                      //           rowTextsCommon(
                      //               "Average Rate", "$rupee 50,000.00",
                      //               leftTextStyle: AppTextStyles
                      //                   .leftRowTextCommon
                      //                   .copyWith(fontSize: 10.sp),
                      //               rightTextStyle: AppTextStyles
                      //                   .rightRowTextCommon
                      //                   .copyWith(
                      //                       fontSize: 16.sp,
                      //                       fontWeight:
                      //                           FontWeight.w600)),
                      //           rowTextsCommon("Total Quantity", "100",
                      //               leftTextStyle: AppTextStyles
                      //                   .leftRowTextCommon
                      //                   .copyWith(fontSize: 10.sp),
                      //               rightTextStyle: AppTextStyles
                      //                   .rightRowTextCommon
                      //                   .copyWith(
                      //                       fontWeight: FontWeight.w600,
                      //                       fontSize: 12.sp)),
                      //           rowTextsCommon("Invoice Total",
                      //               "$rupee 50,00,000.00",
                      //               leftTextStyle: AppTextStyles
                      //                   .leftRowTextCommon
                      //                   .copyWith(fontSize: 10.sp),
                      //               rightTextStyle: AppTextStyles
                      //                   .rightRowTextCommon
                      //                   .copyWith(
                      //                       fontWeight: FontWeight.w600,
                      //                       fontSize: 12.sp)),
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // )
                      // ],
                      //),
                      // ),
                      // Row(
                      //   children: [
                      //     Expanded(
                      //         child: FinancialApprovalCard(
                      //       name: "Credit Approvals",
                      //       value: "15",
                      //       backgroundColor: AppColors.blue.withOpacity(.15),
                      //     )),
                      //     SizedBox(
                      //       width: 16.w,
                      //     ),
                      //     Expanded(
                      //         child: FinancialApprovalCard(
                      //       name: "Debit Clearance",
                      //       value: "15",
                      //       backgroundColor: AppColors.brown.withOpacity(.15),
                      //     )),
                      //   ],
                      // ),
                      // gap2,
                      // Row(
                      //   children: [
                      //     AppTexts.semiboldMediumHeading("Sales Performance",
                      //         fontSize: 18.sp),
                      //     Spacer(),
                      //     TextButton(
                      //         onPressed: () {
                      //           Get.toNamed(SalesPerfomanceList.routeName);
                      //         },
                      //         child: AppTexts.fw4fz4("See All",
                      //             color: AppColors.secondaryLightText))
                      //   ],
                      // ),
                      // gap2,
                      // ReusableListViewBuilder(
                      //   itemList: ["22", "ww"],
                      //   itemBuilder: (context, index) {
                      //     return SalesPerfomanceCard(
                      //       activityCount: "03",
                      //       onTap: () {
                      //         Get.toNamed(SalesPerfomanceList.routeName);
                      //       },
                      //       leadsCount: "05",
                      //       ordersCount: "09",
                      //       manager: "District Sales Manager",
                      //       salesCode: "",
                      //     );
                      //   },
                      // ),
                      // ]

                      ),
                ),
              ),
            ),
          ),
        ));
  }

  GestureDetector todaysRouteSec(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _homeController.todaytrip.value?.day != null
            ? Get.toNamed(TodaysRouteScreen.routeName)
            : AppDialog.showSnackBar("No Data", "No Route today");
      },
      child: Obx(() {
        return Container(
          //   height: 125.h,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                      10.0), // Adjust the radius as needed
                  child: Image.asset(
                    "asset/Route.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: _homeController.todaytrip.value?.day != null
                                ? AppColors.green
                                : AppColors.red,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: AppTexts.heading1(
                              _homeController.todaytrip.value?.day ??
                                  "No Route available",
                              fontSize: 11,
                              color: AppColors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    gap1,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width / 1.4,
                          child: AppTexts.fw4fz4(
                              _homeController.todaytrip.value?.routeName !=
                                          null &&
                                      _homeController.todaytrip.value!.routeName
                                              ?.isNotEmpty ==
                                          true
                                  ? "${_homeController.todaytrip.value?.routeName ?? ''} - ${_homeController.todaytrip.value?.locations?.join(",") ?? ''}"
                                  : "No routes",
                              fontSize: 14.sp,
                              color: AppColors.darkBlue,
                              fontWeight: FontWeight.w500,
                              overflow: true),
                        ),
                        //Spacer(),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.secondary,
                          size: 16.sp,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget homeAppBAr(GlobalKey<ScaffoldState> scaffoldKey) {
    return Obx(() {
      return Row(
        children: [
          Builder(builder: (context) {
            return InkWell(
              onTap: () {
                if (scaffoldKey.currentState != null) {
                  scaffoldKey.currentState!.openDrawer();
                } else {
                  debugPrint("ScaffoldState is null");
                }
              },
              child: AppcustomRoundIconWidegt(
                icon: Icons.menu,
                onTap: () {
                  scaffoldKey.currentState!.openDrawer();
                },
              ),
            );
          }),
          Spacer(),
          Row(
            children: [
              if (_homeController.currentPalce.value.isNotEmpty)
                Icon(
                  Icons.room_outlined,
                  size: 13.sp,
                ),
              SizedBox(
                width: 5.w,
              ),
              Obx(() {
                return AppTexts.fw4fz4(_homeController.currentPalce.value,
                    fontSize: 10.sp);
              })
            ],
          ),
          Spacer(),
          Obx(() {
            final count =
                _notificationController.modelnotication.value?.unreadCount ?? 0;
            return badges.Badge(
              showBadge: count > 0,
              badgeContent: Text(
                count.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
              child: AppcustomRoundIconWidegt(
                icon: Icons.notifications_none,
                onTap: () {
                  Get.toNamed(NotificationScreen.routeName);
                },
              ),
            );
          })
        ],
      );
    });
  }
}

class orderSec extends StatelessWidget {
  const orderSec({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gap2,
        AppTexts.Subheading("Manage Your Orders"),
        gap2,
        Row(
          children: [
            Expanded(
              child: CustomOrdersCard(
                orderName: "Create Order",
                imagePath: "lib/Se/asset/rouncrossGreen.png",
                color: AppColors.green,
                onTap: () {
                  if (Get.isRegistered<CreateOrderController>()) {
                    Get.delete<CreateOrderController>(); // Remove old instance
                  }
                  Get.toNamed(SeCreateOrderScreen.routeName);
                },
              ),
            ),
            SizedBox(
              width: 16.w,
            ),
            Expanded(
              child: CustomOrdersCard(
                orderName: "All Orders",
                imagePath: "lib/Se/asset/cartIon.png",
                color: AppColors.secondaryThem,
                onTap: () {
                  if (Get.isRegistered<AllorderController>()) {
                    Get.delete<AllorderController>(); // Remove old instance
                  }
                  Get.toNamed(AllOdersListScreen.routeName);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class CustomOrdersCard extends StatelessWidget {
  final String orderName;
  final String imagePath;
  final Color color;
  final VoidCallback? onTap;
  final double height;
  final bool isShadow;

  const CustomOrdersCard({
    super.key,
    required this.orderName,
    required this.imagePath,
    required this.color,
    this.height = 100,
    this.isShadow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double imageHeight = height * 0.3;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height.h,
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.only(top: 15, right: 16.w, left: 16.w),
        decoration: BoxDecoration(
          color: isShadow ? null : color,
          boxShadow: isShadow
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.1),
                    spreadRadius: 0,
                    blurRadius: 1,
                  )
                ]
              : [],
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              imagePath,
              height: imageHeight,
            ),
            gap1,
            SizedBox(
              // width: MediaQuery.of(context).size.width / 2.7,
              child: AppTexts.fw4fz4(orderName, overflow: true),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomOrdersCardarrow extends StatelessWidget {
  final String orderName;
  final String imagePath;
  final Color color;
  final VoidCallback? onTap;
  final double height;
  final bool isShadow;

  const CustomOrdersCardarrow({
    super.key,
    required this.orderName,
    required this.imagePath,
    required this.color,
    this.height = 100,
    this.isShadow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double imageHeight = height * 0.3;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height.h,
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 16.w),
        decoration: BoxDecoration(
          color: isShadow ? null : color,
          boxShadow: isShadow
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.1),
                    spreadRadius: 0,
                    blurRadius: 1,
                  )
                ]
              : [],
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              imagePath,
              height: imageHeight,
            ),
            SizedBox(
              height: 14.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTexts.fw4fz4(orderName, overflow: true),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.secondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class NoGlowScrollBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
// Widget punchOutSec(BuildContext context) {
//   String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
//   return Obx(() {
//     return Container(
//       // height: 100,
//       width: MediaQuery.of(context).size.width,
//       decoration: BoxDecoration(
//           color: AppColors.skyBlue.withOpacity(.3),
//           borderRadius: BorderRadius.circular(12.r)),
//       padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
//       child: Row(
//         children: [
//           Expanded(
//               child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               AppTexts.heading1(formattedDate, fontSize: 16),
//               SizedBox(
//                 height: AppSpacings.small10.h,
//               ),
//               Row(
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       AppTexts.heading1("Punch in",
//                           fontSize: 10, fontWeight: FontWeight.w400),
//                       SizedBox(
//                         height: AppSpacings.xxSmall.h,
//                       ),
//                       AppTexts.heading1(
//                           _timeController.modelgetattendance.value?.punchIn ??
//                               "-/-",
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w400),
//                     ],
//                   ),
//                   SizedBox(
//                     width: AppSpacings.small16.w,
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       AppTexts.heading1("Punch out",
//                           fontSize: 10, fontWeight: FontWeight.w400),
//                       SizedBox(
//                         height: AppSpacings.xxSmall.h,
//                       ),
//                       AppTexts.heading1(
//                           _timeController
//                                   .modelgetattendance.value?.punchOut ??
//                               "-/-",
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w400),
//                     ],
//                   ),
//                 ],
//               )
//             ],
//           )),
//           Expanded(
//               child: Column(
//             children: [
//               SizedBox(
//                 height: 5.sp,
//               ),
//               AppTexts.boldHeadingText(
//                   "${_timeController.durationTime.value} ",
//                   color: Color(0xff007BFF)),
//               SizedBox(
//                 height: AppSpacings.xxSmall.h,
//               ),
//               AppButton(
//                 text: _timeController
//                                 .modelgetattendance.value?.punchIn?.isEmpty ==
//                             true ||
//                         _timeController.modelgetattendance.value?.punchOut
//                                 ?.isNotEmpty ==
//                             true
//                     ? "Punchin"
//                     : "Punch out",
//                 onPressed: () {
//                   _timeController.modelgetattendance.value?.punchIn
//                                   ?.isEmpty ==
//                               true ||
//                           _timeController.modelgetattendance.value?.punchOut
//                                   ?.isNotEmpty ==
//                               true
//                       ? _timeController.getpunchin()
//                       : _timeController.getpunchout();
//                 },
//                 textStyle: TextStyle(
//                   fontSize: 10,
//                   color: AppColors.white,
//                 ),
//                 height: 18.h,
//                 width: 100.w,
//               )
//             ],
//           )),
//         ],
//       ),
//     );
//   });
// }

// Widget expandedRowWidget(String text1, String text2) {
//   return Padding(
//     padding: EdgeInsets.only(bottom: 20.h),
//     child: Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(flex: 2, child: AppTexts.fw4fz4(text1, fontSize: 10.sp)),
//         Expanded(
//             flex: 1,
//             child: AppTexts.fw4fz4(text2,
//                 fontSize: 10, fontWeight: FontWeight.w600)),
//       ],
//     ),
//   );
// }
//   Widget tagetAchievemneSec(BuildContext context) {
//   return Container(
//     // height: 190.h,
//     width: MediaQuery.of(context).size.width,
//     decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [
//             Color(0xFF43C6AC),
//             Color(0xFF87DBAD),
//             Color(0xFFA7E6AD),
//             Color.fromARGB(255, 238, 247, 232),
//             Color(0xFFF8FFAE),
//           ],
//           begin: Alignment.bottomLeft,
//           end: Alignment.bottomRight,
//           // stops: [0.0, 0.3, 0.5,.6, 4.0]
//         ),
//         borderRadius: BorderRadius.circular(8.r)),
//     padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Obx(() {
//           return DropdownButton<String>(
//             value: _homeController.selectedMonth.value,
//             hint: Text('Select an item'),
//             icon: Icon(Icons.arrow_drop_down),
//             onChanged: (String? newValue) {
//               _homeController.getTargetAchievementlist(newValue ?? "");
//             },
//             items: _homeController.dropdownItems
//                 .map<DropdownMenuItem<String>>((String value) {
//               return DropdownMenuItem<String>(
//                 value: value,
//                 child: Text(value),
//               );
//             }).toList(),
//           );
//         }),
//         gap2,
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               flex: 3,
//               child: Obx(() {
//                 return Column(
//                   children: [
//                     expandedRowWidget("Achievement Percentage",
//                         "${_homeController.achievementPercentage > 0 ? "${_homeController.achievementPercentage.toStringAsFixed(2)}%" : "0.00"}"),
//                     expandedRowWidget("Target",
//                         "${_homeController.targetachievement.value?.targets?.isNotEmpty == true ? _homeController.targetachievement.value?.targets![0].targetQuantity ?? 0 : 0} Ton"),
//                     expandedRowWidget("Achievement",
//                         "${_homeController.targetachievement.value?.achievedQuantity ?? 0} Ton"),
//                     expandedRowWidget(
//                       "Remaining Target",
//                       "${_homeController.remainingquantity.isNotEmpty && _homeController.remainingquantity != "0" ? "${_homeController.remainingquantity} Ton" : "0"}",
//                     ),
//                   ],
//                 );
//               }),
//             ),
//             Expanded(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Image.asset(
//                     "lib/Se/asset/victoryIcon.png",
//                     height: 72.h,
//                     alignment: Alignment.topCenter,
//                   ),
//                   SizedBox(
//                     height: 5.h,
//                   ),
//                   AppButton(
//                     text: "View all",
//                     height: 20,
//                     onPressed: () {
//                       Get.toNamed(SeTargetAchievementScreen.routeName);
//                     },
//                     textStyle: AppTextStyles.appButton.copyWith(fontSize: 13),
//                   )
//                 ],
//               ),
//             )
//           ],
//         )
//       ],
//     ),
//   );
// }
