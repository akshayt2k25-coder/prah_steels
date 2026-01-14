import 'dart:io';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/roun_icon_widget.dart';
import 'package:prabhusteels/Se/feature/home/screens/notification.dart';
import 'package:prabhusteels/Se/feature/profile/widget/date_widget.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/dealer_drawer.dart';
import 'package:prabhusteels/Dealer/feature/all_order/view/dealer_all_order.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/view/credit_notes_view.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/view/order_request.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/view/payment_history.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_list_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/view/create_order_screen.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/widget/customordercard.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/widget/customordercardarrow.dart';
import 'package:prabhusteels/Se/feature/home/screens/widget/key_perfomance_matrix_card.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/controler/dealer_home_controller.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/view/outstanding_payment.dart';
import 'package:prabhusteels/Dealer/feature/profile/controller/dealer_profile_controller.dart';

class DashboardDealer extends StatelessWidget {
  DashboardDealer({super.key});
  static const routeName = "/dealerdashboard";
  late final _profileConroller = Get.put(DealerProfileController());
  late final controller = Get.find<DealerHomemaincontroller>();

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
          drawer: DealerDrawer(),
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
                        gap,
                        Obx(() {
                          return AppTexts.heading(
                            "Welcome ${_profileConroller.user.value.name} to your Dashboard",
                          );
                        }),
                        gap,
                        textField(onTAp: () {
                          Get.toNamed(AllOdersListScreen.routeName,
                              arguments: {"search": true});
                        }),
                        gap1,
                        AppTexts.Subheading("Manage Your Orders"),
                        gap1,
                        Row(
                          children: [
                            Expanded(
                              child: CustomOrdersCard(
                                orderName: "Create Order",
                                imagePath: "lib/Se/asset/rouncrossGreen.png",
                                color: AppColors.green,
                                onTap: () {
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
                                  Get.toNamed(
                                      dealerallorderListScreen.routeName);
                                },
                              ),
                            ),
                          ],
                        ),
                        gap1,
                        AppTexts.Subheading(
                            "Manage Order request & Credit Notes"),
                        gap1,
                        Obx(() {
                          return Row(
                            children: [
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  name: "Order Request",
                                  backgroundClr:
                                      Color(0xffCFBAF0).withOpacity(.45),
                                  valueColor: AppColors.secondary,
                                  value: controller.orderList.value.length
                                          .toString() ??
                                      "",
                                  onTap: () {
                                    Get.toNamed(
                                        DealerappOrderRequestsScreen.routeName);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: KeyPerfomanceMatrixCard(
                                  name: "Credit Notes",
                                  backgroundClr:
                                      Color(0xff8EECF5).withOpacity(.45),
                                  valueColor: AppColors.secondary,
                                  value: controller
                                          .outstandingPaymentList.value.length
                                          .toString() ??
                                      "",
                                  onTap: () {
                                    Get.toNamed(
                                        CreditNotesListScreen.routeName);
                                  },
                                ),
                              ),
                            ],
                          );
                        }),
                        gap1,
                        AppTexts.Subheading("Want to Review Payments?"),
                        gap1,
                        AppTexts.fw4fz4(
                          "Effortlessly track, manage, all your payments.",
                        ),
                        gap1,
                        Row(
                          children: [
                            Expanded(
                              child: CustomOrdersCardarrow(
                                orderName: "Payment History",
                                imagePath: "asset/rupee.png",
                                color: AppColors.primary,
                                isShadow: false,
                                onTap: () {
                                  Get.toNamed(
                                      PaymenthistoryListScreen.routeName);
                                },
                              ),
                            ),
                          ],
                        ),
                        gap1,
                        Row(
                          children: [
                            Expanded(
                              child: CustomOrdersCardarrow(
                                isShadow: false,
                                orderName: "Outstanding Payments",
                                imagePath: "asset/Outstandingpayment.png",
                                color: AppColors.primary,
                                onTap: () {
                                  Get.toNamed(
                                      DealerOutstandingPaymentAsoMAinScreen
                                          .routeName);
                                },
                              ),
                            ),
                          ],
                        ),
                        gap1,
                         SizedBox(
                      height: 40,
                      child: Obx(() {
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 10),
                          itemCount: controller.productsList.length,
                          itemBuilder: (context, index) {
                            final data = controller.productsList[index];
                            return Obx(() {
                              final isSelected =
                                  controller.selectedProduct.value == data;
                              return FilterButton(
                                text: data.productName ?? "",
                                onTap: () =>
                                    controller.selectProductType(data),
                                backgroundColor: isSelected
                                    ? AppColors.secondaryThem
                                    : AppColors.primary,
                                textStyle: TextStyle(
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.secondary,
                                ),
                              );
                            });
                          },
                        );
                      }),
                    ),gap,
                        AppTexts.Subheading(
                          "Monthly Transactions",
                        ),
                        gap1,
                        AppTexts.fw4fz4(
                            "Choose Year & Month to View Transactions."),
                        gap1,
                        Obx(() {
                          return Row(
                            children: [
                              Expanded(
                                child: CustomDropDownWidget<String>(
                                  title: "Select Month",
                                  suffixIconData: Icons.keyboard_arrow_down,
                                  getItemTAble: (ak) => ak,
                                  onSuffixIcon: () {},
                                  onChanged: (va) {
                                    controller.selectMonthFunc(va ?? "");
                                  },
                                  itemList: const [
                                    "January",
                                    "February",
                                    "March",
                                    "April",
                                    "May",
                                    "June",
                                    "July",
                                    "August",
                                    "September",
                                    "October",
                                    "November",
                                    "December"
                                  ],
                                  selectedItem: controller.selectedMonth.value,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Obx(() {
                                return Expanded(
                                  child: YearDropdown(
                                    title: "Select Year",
                                    onChanged: (va) {
                                      controller.selectYearFunc(va ?? "2026");
                                      // debugPrint("Selected Year: $selectedYear");
                                      // controller.selectedYear.value = selectedYear ?? "";
                                      // int monthNumeric = _getMonthNumericValue(
                                      //     controller.selectedMonth.value);
                                      // controller.getTargetAchievement(
                                      //   monthNumeric.toString(), // Convert month to string
                                      //   selectedYear ?? "", // Pass selected year
                                      // );
                                    },
                                    hintText: "Select Year",
                                    selectedItem: controller.selectedYear.value,
                                  ),
                                );
                              }),
                            ],
                          );
                        }),
                        gap1,
                        Obx(() {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 16.h),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('asset/report_card.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppTexts.semiboldMediumHeading(
                                      "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                                      fontSize: 18.sp),
                                  gap,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          AppTexts.fw4fz4("Total Quantity",
                                              fontSize: 12.sp),
                                          AppTexts.heading1(
                                              controller.dataModelMonthTransactionSummary
                                                          .value.totalQuantity !=
                                                      null
                                                  ? "${controller.dataModelMonthTransactionSummary.value.totalQuantity.toString() ?? "0"} Ton"
                                                  : "",
                                              fontSize: 22.5.sp,
                                              color: AppColors.orange),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          AppTexts.fw4fz4("Total Transactions",
                                              fontSize: 12.sp),
                                          AppTexts.heading1(
                                              controller
                                                          .dataModelMonthTransactionSummary
                                                          .value
                                                          .totalTransaction ==
                                                      null
                                                  ? "0"
                                                  : "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.dataModelMonthTransactionSummary.value.totalTransaction.toString() ?? "0.00")}" ??
                                                      "",
                                              fontSize: 22.5.sp,
                                              color: AppColors.green),
                                        ],
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        gap1,
                        AppTexts.heading("My Targets"),
                        gap1,
                        AppTexts.fw4fz4(
                            "Select a year and month to view your targets and achievements."),
                        gap1,
                        Obx(() {
                          return Row(
                            children: [
                              Expanded(
                                child: CustomDropDownWidget<String>(
                                  title: "Select Month",
                                  suffixIconData: Icons.keyboard_arrow_down,
                                  getItemTAble: (ak) => ak,
                                  onSuffixIcon: () {},
                                  onChanged: (va) {
                                    controller.selectMonthTagetFunc(va ?? "");
                                  },
                                  itemList: const [
                                    "January",
                                    "February",
                                    "March",
                                    "April",
                                    "May",
                                    "June",
                                    "July",
                                    "August",
                                    "September",
                                    "October",
                                    "November",
                                    "December"
                                  ],
                                  selectedItem:
                                      controller.selectedMonth_target.value,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Obx(() {
                                return Expanded(
                                  child: YearDropdown(
                                    title: "Select Year",
                                    onChanged: (va) {
                                      controller
                                          .selectYearTargetFunc(va ?? "2026");
                                    },
                                    hintText: "Select Year",
                                    selectedItem:
                                        controller.selectedYear_target.value,
                                  ),
                                );
                              }),
                            ],
                          );
                        }),
                        gap,
                        Obx(() {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 16.h),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('asset/report_card.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppTexts.Subtext(
                                    "${controller.selectedMonth_target.value}, ${controller.selectedYear_target.value}",
                                  ),
                                  gap,
                                  AppTexts.semiboldMediumHeading(
                                    "Quantity",
                                  ),
                                  gap,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          AppTexts.fw4fz4("Target",
                                              fontSize: 12.sp),
                                          AppTexts.heading1(
                                              controller.dataModelTarget.value
                                                          .targetQuantity !=
                                                      null
                                                  ? "${controller.dataModelTarget.value.targetQuantity.toString() ?? "0"} Ton"
                                                  : "",
                                              fontSize: 22.5.sp,
                                              color: AppColors.orange),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          AppTexts.fw4fz4("Acheived",
                                              fontSize: 12.sp),
                                          AppTexts.heading1(
                                              controller.dataModelTarget.value
                                                          .achievedQuantity ==
                                                      null
                                                  ? "0"
                                                  : "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.dataModelTarget.value.achievedQuantity.toString() ?? "0.00")} Ton" ??
                                                      "",
                                              fontSize: 22.5.sp,
                                              color: AppColors.green),
                                        ],
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        gap1,
                        AppTexts.heading("Ledger Statements"),
                        gap1,
                        AppTexts.fw4fz4(
                            "Choose From and To Date to Download Ledgers."),
                        // gap1,
                        // SizedBox(
                        //   height: 40,
                        //   child: Obx(() {
                        //     return ListView.separated(
                        //       scrollDirection: Axis.horizontal,
                        //       separatorBuilder: (_, __) =>
                        //           const SizedBox(width: 10),
                        //       itemCount: controller.productsList.length,
                        //       itemBuilder: (context, index) {
                        //         final data = controller.productsList[index];
                        //         return Obx(() {
                        //           final isSelected =
                        //               controller.selectedProduct.value == data;
                        //           return FilterButton(
                        //             text: data.productName ?? "",
                        //             onTap: () =>
                        //                 controller.selectProductType(data),
                        //             backgroundColor: isSelected
                        //                 ? AppColors.secondaryThem
                        //                 : AppColors.primary,
                        //             textStyle: TextStyle(
                        //               color: isSelected
                        //                   ? AppColors.white
                        //                   : AppColors.secondary,
                        //             ),
                        //           );
                        //         });
                        //       },
                        //     );
                        //   }),
                        // ),
                        gap1,
                        Row(
                          children: [
                            Expanded(
                              child: ActiveDateFormField(
                                  format: DateFormat('dd/MM/yyyy'),
                                  controller: controller.fromDateController,
                                  label: "From Date ",
                                  onSaved: (newValue) {
                                    if (newValue != null) {
                                      controller.fromDateController.text =
                                          DateFormat('dd/MM/yyyy')
                                              .format(newValue);
                                    }
                                    controller.getLedger();
                                  },
                                  enable: true),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: ActiveDateFormField(
                                  format: DateFormat('dd/MM/yyyy'),
                                  controller: controller.toDateController,
                                  label: "To Date ",
                                  onSaved: (newValue) {
                                    if (newValue != null) {
                                      controller.toDateController.text =
                                          DateFormat('dd/MM/yyyy')
                                              .format(newValue);
                                    }
                                    controller.getLedger();
                                    // widget.promisedReceiptDate2.text=   DateFormat('dd-MM-yyyy').format(newValue!);
                                  },
                                  enable: true),
                            ),
                          ],
                        ),
                        gap1,
                        GestureDetector(
                          onTap: () {
                            popovermenu();
                          },
                          child: Row(
                            children: [
                              Container(
                                width: Get.width - 50,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: AppColors.secondaryThem,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color:
                                          AppColors.secondary.withOpacity(.5)),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Text(
                                        " Download Ledger ",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.file_download_outlined,
                                        color: AppColors.primary,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ]),
                ),
              ),
            ),
          ),
        ));
  }

  popovermenu() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.file_download_outlined,
              size: 40,
              color: AppColors.secondaryThem,
            ),
            const SizedBox(height: 10),
            const Text(
              "Select a format to download.",
              style: TextStyle(
                fontSize: 16,
                color: AppColors.black,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            // ------- Download PDF -------
            GestureDetector(
              onTap: () {
                controller.exportDataGridToPdf();
                // Get.back();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Download PDF",
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.picture_as_pdf_outlined,
                        size: 20, color: AppColors.black),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            // ------- Download Excel -------
            GestureDetector(
              onTap: () {
                controller.exportDataGridToExcel();
                Get.back();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Download Excel Sheet",
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.table_view_outlined,
                        size: 20, color: AppColors.black),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // ------- Cancel -------
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.black),
                ),
                child: const Center(
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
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
              if (controller.currentPlace.value.isNotEmpty)
                Icon(
                  Icons.room_outlined,
                  size: 13.sp,
                ),
              SizedBox(
                width: 5.w,
              ),
              Obx(() {
                return AppTexts.fw4fz4(controller.currentPlace.value,
                    fontSize: 10.sp);
              })
            ],
          ),
          Spacer(),
          AppcustomRoundIconWidegt(
            icon: Icons.notifications_none,
            onTap: () {
              Get.toNamed(NotificationScreen.routeName);
            },
          )
        ],
      );
    });
  }
}

class NoGlowScrollBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
