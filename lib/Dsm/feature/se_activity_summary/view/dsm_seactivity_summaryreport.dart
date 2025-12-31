import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/controller/dsm_seactivity_summary.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/view/dsm_seactivity_summaryreport_for_individual.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/view/dsm_seactivity_summaryreport_list_tile.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';

class DsmseactivitysummaryListScreen extends StatelessWidget {
  DsmseactivitysummaryListScreen({super.key});
  static const routeName = "/dsmseactivitysummaryListScreen";
  List<String> statusList = ["Pending", "Deliverd", "Dispatched"];
  late final controller = Get.find<dsmseactivitysummarycontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "SE Activity Report",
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
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            separatorBuilder:
                                (BuildContext context, int index) {
                              return SizedBox(
                                width: 10,
                              );
                            },
                            itemCount: controller.productTypeList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return Obx(() {
                                return FilterButton(
                                    text: controller.productTypeList
                                        .value[index].displayName,
                                    onTap: () {
                                      controller.selectProductType(
                                          controller
                                              .productTypeList[index]);
                                    },
                                    backgroundColor: controller
                                                .selecytedProduct.value ==
                                            controller
                                                .productTypeList[index]
                                        ? AppColors.secondaryThem
                                        : AppColors.primary,
                                    textStyle: TextStyle(
                                        color: controller
                                                    .selecytedProduct.value ==
                                                controller
                                                    .productTypeList[index]
                                            ? AppColors.white
                                            : AppColors.secondary));
                              });
                            },
                          ),
                        ),
                        gap2,
                    // Row(
                    //   children: [
                    //     PerfomanceCard(name: "Deal Dropped ", value: "01"),
                    //     SizedBox(
                    //       width: 60.w,
                    //     ),
                    //   ],
                    // ),
                    AppTexts.fw4fz4(
                      "Select a year and month to view SE Activities.",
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
                                  debugPrint("Selected Year: $va");
                                  controller.selectYearFunc(va ?? "2025");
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
                              AppTexts.Subheading(
                                "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                              ),
                              gap2,
                              AppTexts.Subtext(
                                "Total Activities",
                              ),
                              AppTexts.boldHeadingText(
                                  (controller.Modeldsmactivityreport.value
                                              .totalActivitiesForPeriod ??
                                          0)
                                      .toString(),
                                  color: AppColors.green),
                            ],
                          ),
                        ),
                      );
                    }),
                    gap2,
                    Row(
                      children: [
                        AppTexts.fw4fz4(
                          "View Activities made by SEs here.",
                          color: AppColors.secondaryLightText,
                        ),
                      ],
                    ),
                    gap2,
                    Obx(() {
                      return ReusableListViewBuilder(
                        itemList: controller
                                .Modeldsmactivityreport.value.activityReport ??
                            [],
                        itemBuilder: (context, index) {
                          final seorderreport = controller
                              .Modeldsmactivityreport.value.activityReport![index];
                          return DsmSeacticitysummaryListCard(
                            onTap: () {
                              Get.toNamed(
                                  Dsmseactivitysummarydetailedviewforindividual
                                      .routeName,
                                  arguments: {
                                    "employee_id":
                                        seorderreport.employeeId.toString(),
                                    "total_activity": seorderreport
                                        .totalActivities
                                        .toString(),
                                    "app_bar_name":
                                        "${seorderreport.employeeName} - ${seorderreport.employeeCode}"
                                  });
                            },
                            model: controller.Modeldsmactivityreport.value
                                .activityReport![index],
                          );
                        },
                      );
                    })
                  ],
                ),
              ),
            )),
            gap2
          ],
        ),
      ),
    );
  }
}
