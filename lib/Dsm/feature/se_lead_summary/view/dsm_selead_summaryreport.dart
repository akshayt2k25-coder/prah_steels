import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/controller/dsm_lead_report_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/view/dsm_selead_summaryreport_for_individual.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/view/dsm_selead_summaryreport_list_screen.dart';

class DsmseleadsummaryListScreen extends StatelessWidget {
  DsmseleadsummaryListScreen({super.key});
  static const routeName = "/dsmseleadsummaryListScreen";
  List<String> statusList = ["Pending", "Deliverd", "Dispatched"];
  late final controller = Get.find<dsmsLeadReportcontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Lead Report",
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
                      "Select a year and month to view Leads.",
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
                    Container(
                      width: MediaQuery.of(context).size.width,
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 16.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        image: DecorationImage(
                          image: AssetImage('asset/report_card.png'),
                          fit: BoxFit.cover, // Adjust this property as needed
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Obx(() {
                                return AppTexts.Subheading(
                                  "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                                );
                              }),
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
                                    return AppTexts.boldHeadingText(
                                      (controller
                                                  .Modeldsmleadreport
                                                  .value
                                                  .totalLeadsForPeriod
                                                  ?.opened ??
                                              0)
                                          .toString(),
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
                                    return AppTexts.boldHeadingText(
                                      (controller.Modeldsmleadreport.value
                                                  .totalLeadsForPeriod?.won ??
                                              0)
                                          .toString(),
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
                                    return AppTexts.boldHeadingText(
                                      (controller.Modeldsmleadreport.value
                                                  .totalLeadsForPeriod?.lost ??
                                              0)
                                          .toString(),
                                      color: AppColors.red,
                                    );
                                  }),
                                ],
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    gap2,
                    Obx(() {
                      return Row(
                        children: [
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
                        ],
                      );
                    }),
                    Row(
                      children: [
                        AppTexts.fw4fz4(
                          "View all Leads made by employees here.",
                          color: AppColors.secondaryLightText,
                        ),
                      ],
                    ),
                    gap2,
                    Obx(() {
                      return ReusableListViewBuilder(
                          itemList: controller.leadReportList.value ?? [],
                          itemBuilder: (context, index) {
                            var data = controller.leadReportList[index];
                            return DsmSeLeadsummaryListCard(
                              trailText: "Total Leads",
                              employeeName:
                                  "${data?.employeeName ?? ""} -${data?.employeeCode ?? ""} ",
                              totalSales: data?.totalLeads.toString() ?? "",
                              onTAp: () {
                                Get.toNamed(
                                    Dsmseleadsummarydetailedviewforindividual
                                        .routeName,
                                    arguments: {
                                        "productid": controller
                                            .selectedProduct.value.productId
                                            .toString(),
                                            "year":controller.selectedYear.value,
                                            "month":controller.selectedMonth.value,
                                      "id": data?.employeeId.toString(),
                                      "app_bar_name":
                                          "${data?.employeeName} - ${data?.employeeCode}"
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
