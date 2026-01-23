import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/view/rsm_selead_overviewreport_list_tile.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/controller/rsm_selead_overviewreport_controller.dart';
import 'package:prabhusteels/Rsm/feature/lead_overview_report/view/rsm_selead_overviewreport_for_individual.dart';

class RsmseleadsummaryListScreen extends StatelessWidget {
  RsmseleadsummaryListScreen({super.key});
  static const routeName = "/rsmseleadsummaryListScreen";
  List<String> statusList = ["Pending", "Deliverd", "Dispatched"];
  late final controller = Get.find<RsmseLeadReportcontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Lead Overview Report",
              // trailingIcon: Icons.list,
              // trailingPress: () {
              //   OrderoverviwbottomSheet();
              // },
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                                onTap: () => controller.selectProductType(data),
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
                    ),
                    gap2,
                    AppTexts.fw4fz4(
                      "Select a year and month to view Sales Leads.",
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
                                onChanged: (selectedYear) {
                                  controller.selectedYear(selectedYear);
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
                    Obx(() {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          image: DecorationImage(
                            image: AssetImage('asset/report_card.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                AppTexts.Subheading(
                                  "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                                ),
                              ],
                            ),
                            gap2,
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTexts.Subtext("Lead open"),
                                    gap1,
                                    Obx(() {
                                      return AppTexts.heading(
                                        controller.leadReportList.value
                                                .totalLeadsForPeriod?.opened
                                                .toString() ??
                                            "",
                                        color: AppColors.orange,
                                      );
                                    }),
                                  ],
                                ),
                                Spacer(),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTexts.Subtext("Lead won"),
                                    gap1,
                                    Obx(() {
                                      return AppTexts.heading(
                                        controller.leadReportList.value
                                                .totalLeadsForPeriod?.won
                                                .toString() ??
                                            "",
                                        color: AppColors.green,
                                      );
                                    }),
                                  ],
                                ),
                                Spacer(),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTexts.Subtext("Lead lost"),
                                    gap1,
                                    Obx(() {
                                      return AppTexts.heading(
                                        controller.leadReportList.value
                                                .totalLeadsForPeriod?.lost
                                                .toString() ??
                                            "",
                                        color: AppColors.red,
                                      );
                                    }),
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                    SizedBox(
                      height: 5.h,
                    ),
                    Divider(),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() {
                      return Row(
                        children: [
                          if (Variables.chooseType == "RSM") ...[
                            FilterButton(
                                text: "SE",
                                onTap: () {
                                  controller.filterFunction("1");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "1"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "1"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "ASO",
                                onTap: () {
                                  controller.filterFunction("2");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "2"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "2"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "DSM",
                                onTap: () {
                                  controller.filterFunction("3");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "3"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "3"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                          ],
                          if (Variables.chooseType == "SM") ...[
                            FilterButton(
                                text: "SE",
                                onTap: () {
                                  controller.filterFunction("1");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "1"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "1"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "ASO",
                                onTap: () {
                                  controller.filterFunction("2");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "2"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "2"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "DSM",
                                onTap: () {
                                  controller.filterFunction("3");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "3"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "3"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                            SizedBox(
                              width: 9,
                            ),
                            FilterButton(
                                text: "RSM",
                                onTap: () {
                                  controller.filterFunction("4");
                                },
                                backgroundColor:
                                    controller.filterValue.value == "4"
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                textStyle: TextStyle(
                                    color: controller.filterValue.value == "4"
                                        ? AppColors.white
                                        : AppColors.secondary)),
                          ]
                        ],
                      );
                    }),
                    gap2,
                    Row(
                      children: [
                        AppTexts.fw4fz4(
                          "View Leads made by Sales here.",
                        ),
                      ],
                    ),
                    Obx(() {
                      return ReusableListViewBuilder(
                          itemList: controller.lisLeadReport.value ?? [],
                          itemBuilder: (context, index) {
                            var data = controller.lisLeadReport[index];
                            return RsmSeleadsummaryListCard(
                              trailText: "Total Leads",
                              employeeName:
                                  "${data.employeeName ?? ""} -${data.employeeCode ?? ""} ",
                              totalSales: data.totalLeads.toString() ?? "",
                              onTAp: () {
                                Get.toNamed(
                                    Rsmseleadsummarydetailedviewforindividual
                                        .routeName,
                                    arguments: {
                                      "productid": controller
                                          .selectedProduct.value.productId
                                          .toString(),
                                      "id": data.employeeId.toString(),
                                      "app_bar_name":
                                          "${data.employeeName} - ${data.employeeCode}",
                                      "selected_month":
                                          controller.selectedMonth.value,
                                      "selected_year":
                                          controller.selectedYear.value
                                    });
                              },
                            );
                          });
                    })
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
