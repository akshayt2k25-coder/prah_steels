import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/controller/dsm_seorder_summary_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/view/dsm_seorder_summaryreport_list_screen.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/view/dsm_seorder_summaryreport_for_individual.dart';

class DsmseordersummaryListScreen extends StatelessWidget {
  DsmseordersummaryListScreen({super.key});
  static const routeName = "/dsmseordersummaryListScreen";
  late final controller = Get.find<dsmseordersummarycontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Order Report",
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
                        gap2,
                    AppTexts.fw4fz4(
                      "Select a year and month to view orders.",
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
                                  debugPrint("Selected Year: $va");
                                  controller.selectYearFunc(va ?? "2026");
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
                                "Total Orders",
                              ),
                              AppTexts.boldHeadingText(
                                  controller.Modeldsmorderreport.value
                                              .totalOrdersForPeriod !=
                                          null
                                      ? controller.Modeldsmorderreport.value
                                              .totalOrdersForPeriod
                                              .toString() ??
                                          "0"
                                      : "0",
                                  color: AppColors.green),
                            ],
                          ),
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
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      children: [
                        AppTexts.fw4fz4(
                          "View all orders made by employees here.",
                          color: AppColors.secondaryLightText,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Obx(() {
                      return ReusableListViewBuilder(
                        itemList: controller.OrderList.value ?? [],
                        itemBuilder: (context, index) {
                          final data = controller.OrderList[index];
                          return DsmSeordersummaryListCard(
                            model: controller.OrderList[index],
                            onTap: () {
                              Get.toNamed(
                                  Dsmseordersummarydetailedviewforindividual
                                      .routeName,
                                  arguments: {
                                    "employee_id": data.employeeId.toString(),
                                    "month":controller.selectedMonth.value,
                                    "year":controller.selectedYear.value,
                                    "total_order": data.totalOrders.toString(),
                                    "product_id":controller.selectedProduct.value.productId.toString(),
                                    "app_bar_name":
                                        "${data.employeeName} - ${data.employeeCode}"
                                  });
                            },
                          );
                        },
                      );
                    })
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
