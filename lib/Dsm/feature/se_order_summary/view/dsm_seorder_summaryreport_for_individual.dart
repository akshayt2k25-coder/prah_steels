import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/no_data_found.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_detailed_view.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/controller/dsm_seorder_summary_for_individual_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/view/dsm_sesales_summaryreport_individual_list_screen.dart';

class Dsmseordersummarydetailedviewforindividual extends StatelessWidget {
  Dsmseordersummarydetailedviewforindividual({super.key});
  static const routeName = "/dsmseordersummarydetailedviewforindividual";
  late final controller = Get.find<dsmseordersummaryforindividualcontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                  appBArName: controller.appBarName.value);
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    AppTexts.fw4fz4(
                      "Select a year and month to view Orders.",
                    ),
                    gap2,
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
                                // debugPrint("Selected month: $va");
                                // controller.selectedMonth.value = va ?? "";
                                // int monthNumeric = _getMonthNumericValue(va ?? "");
                                // debugPrint(monthNumeric);
                                // controller.getTargetAchievement(
                                //   monthNumeric.toString(),
                                //   controller.selectedYear.value,
                                // );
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
                    gap2,
                    AppTexts.Subheading(
                      "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                    ),
                    gap2,
                    AppTexts.Subtext("Total Orders"),
                    gap1,
                    Obx(() {
                      return AppTexts.boldHeadingText(
                        "${controller.selectedtotalorder.value.toString()}",
                        color: AppColors.green,
                      );
                    }),
                    Divider(),
                    gap2,
                    AppTexts.Subheading(
                      "Basic Information",
                    ),
                    gap2,
                    Obx(() {
                      return CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              " Employee Name",
                              controller
                                      .Modeldsmseorderreportforindividualreport
                                      .value
                                      .employee
                                      ?.name ??
                                  ""),
                          rowTextsCommon(
                              " Employee Code",
                              controller
                                      .Modeldsmseorderreportforindividualreport
                                      .value
                                      .employee
                                      ?.employeeCode ??
                                  ""),
                          rowTextsCommon(
                              " Email",
                              controller
                                      .Modeldsmseorderreportforindividualreport
                                      .value
                                      .employee
                                      ?.email ??
                                  ""),
                          rowTextsCommon(
                              " Phone",
                              controller
                                      .Modeldsmseorderreportforindividualreport
                                      .value
                                      .employee
                                      ?.phone ??
                                  "",
                              padding: EdgeInsets.zero),
                        ],
                      );
                    }),
                    gap2,
                    AppTexts.fw4fz4(
                      "View total orders for this Executive.",
                      color: AppColors.secondaryLightText,
                    ),
                    gap2,
                    Obx(() {
                      return Row(
                        children: [
                          FilterButton(
                              text: "Accepted Orders",
                              onTap: () {
                                controller.filterFunction("Accounts Approved");
                              },
                              backgroundColor: controller.filterValue.value ==
                                      "Accounts Approved"
                                  ? AppColors.secondaryThem
                                  : AppColors.primary,
                              textStyle: TextStyle(
                                  color: controller.filterValue.value ==
                                          "Accounts Approved"
                                      ? AppColors.white
                                      : AppColors.secondary)),
                          SizedBox(
                            width: 9,
                          ),
                          FilterButton(
                              text: "Rejected Orders",
                              onTap: () {
                                controller.filterFunction("Accounts Rejected");
                              },
                              backgroundColor: controller.filterValue.value ==
                                      "Accounts Rejected"
                                  ? AppColors.secondaryThem
                                  : AppColors.primary,
                              textStyle: TextStyle(
                                  color: controller.filterValue.value ==
                                          "Accounts Rejected"
                                      ? AppColors.white
                                      : AppColors.secondary)),
                        ],
                      );
                    }),
                    gap2,
                    Obx(() {
                      return controller.ordersList.value.isEmpty
                          ? NoDataFound()
                          : ReusableListViewBuilder(
                              itemList: controller.ordersList.value ?? [],
                              itemBuilder: (context, index) =>
                                  DsmseordersummaryListscreen(
                                      onTap: () {
                                        Get.toNamed(
                                            AllOrdersDetailedViewScreen
                                                .routeName,
                                            arguments: {
                                              "is_direct": false,
                                              "order_id": controller.ordersList
                                                  .value[index].orderId
                                                  .toString()
                                            });
                                      },
                                      model:
                                          controller.ordersList.value[index]),
                            );
                    }),
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
