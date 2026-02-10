import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/view/dsm_sesales_summaryreport_list_screen.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/view/dsm_sesales_summaryreport_for_individual.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/controller/dsm_sesales_summaryreport_controller.dart';

class DsmsealessummaryreportList extends StatelessWidget {
  DsmsealessummaryreportList({super.key});
  static const routeName = "/dsmsealessummaryreportList";
  late final controller = Get.find<DsmSesalesSummaryreportController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Sales Report",
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  return Column(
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
                      ),
                      gap2,
                      AppTexts.fw4fz4(
                        "Select a year and month to view total Sales.",
                      ),
                      gap2,
                      Row(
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
                          Expanded(
                            child: YearDropdown(
                              title: "Select Year",
                              onChanged: (selectedYear) {
                                controller
                                    .selectYearFunc(selectedYear ?? "2026");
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
                          ),
                        ],
                      ),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTexts.Subheading(
                                "${controller.selectedMonth.value}, ${controller.selectedYear.value}",
                              ),
                              gap2,
                              AppTexts.Subtext(
                                " Total Qty ",
                              ),
                              AppTexts.boldHeadingText(
                                  "  ${controller.Modeldsmsalessummaryreport.value.totalQtyForPeriod}",
                                  color: AppColors.green),
                              gap2,
                              AppTexts.Subtext(
                                " Total Sales Amount ",
                              ),
                              AppTexts.boldHeadingText(
                                  " $rupee ${controller.Modeldsmsalessummaryreport.value.totalSalesForPeriod}",
                                  color: AppColors.red),
                            ],
                          ),
                        );
                      }),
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
                      AppTexts.fw4fz4(
                        "View all sales made by employees here.",
                        color: AppColors.secondaryLightText,
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Obx(() {
                        return ReusableListViewBuilder(
                            itemList: controller.salesReportList.value ?? [],
                            itemBuilder: (context, index) {
                              var data = controller.salesReportList[index];
                              return DsmSeSalessummaryListCard(
                                employeeName:
                                    "${data.employeeName ?? ""} -${data.employeeCode ?? ""} ",
                                totalSales: AppFormatter
                                    .formatNumberFromStringtoDoblewithComas(
                                        data.totalSalesReport.toString() ?? ""),
                                totalQty: data.totalQty?.toDouble() ?? 0,
                                onTAp: () {
                                  Get.toNamed(
                                      Dsmsesalessummaryreportdetailedviewforindividual
                                          .routeName,
                                      arguments: {
                                        "productid": controller
                                            .selectedProduct.value.productId
                                            .toString(),
                                        "year": controller.selectedYear.value,
                                        "month": controller.selectedMonth.value,
                                        "id": data.employeeId.toString(),
                                        "qty": data.totalQty.toString(),
                                        "amount":
                                            data.totalSalesReport.toString(),
                                        "app_bar_name":
                                            "${data.employeeName} - ${data.employeeCode}",
                                      });
                                },
                              );
                            });
                      })
                    ],
                  );
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
