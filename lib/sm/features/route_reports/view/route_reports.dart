import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/employee_name_search.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Sm/features/route_reports/view/route_report_list_tile.dart';
import 'package:prabhusteels/Sm/features/route_reports/view/route_reports_detailedscreen.dart';
import 'package:prabhusteels/Sm/features/route_reports/controller/route_reports_controller.dart';

class RoutereportoverviewList extends StatelessWidget {
  RoutereportoverviewList({super.key});
  static const routeName = "/routereportoverviewList";
  late final controller = Get.find<Routereportoverviewcontrolller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Route Report",
              //trailingIcon: Icons.list,
              // trailingPress: () {
              //   DsmtotalsalesfilterbottomSheet();
              // },
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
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
                      gap,




                      Row(
                        children: [
                          FilterButton(
                              text: "Sales Executive",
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
                              text: "Area Sales Officers",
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
                      ),
                      gap2,
                      SearchEmployeeByNmae(
                        id: controller.filterValue.value,
                        title: "Select Employee",
                        key: controller.employeeState,
                        productId:controller.selectedProduct.value.productId.toString() ,
                        controller: controller.employeeController.value,
                        maxSelection: 1,
                        onChanged: (list) {
                          debugPrint("list$list");
                          controller.dataSelection(list);
                          // widget.formData.employees = list;
                          // if(!widget.category.hasStartMeter && widget.formData.employees.isNotEmpty) {
                          //   calculateClass();
                          // }
                          // if(list.isEmpty){
                          //   eligibleAmount(widget.formData.selectedClass?.policy?.gradeAmount);
                          // }
                          // debugPrint(list.length);
                        },
                        items: [],
                      ),
                      gap2,
                      AppTexts.fw4fz4(
                          "Select a year and month to view Route Report.",
                          fontSize: 14.sp,
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w300),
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
                        if (controller.employeeData.value?.name == null ||
                            controller.employeeData.value?.name?.isEmpty ==
                                true) {
                          return SizedBox.shrink();
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Divider(),
                            gap2,
                            AppTexts.heading(
                              "Employee & Route Summary",
                              color: AppColors.secondaryLightText,
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                    "Employee",
                                    controller.employeeData.value?.name ??
                                        "Nil"),
                                rowTextsCommon(
                                    "Email",
                                    controller.employeeData.value?.email ??
                                        "Nil"),
                                rowTextsCommon(
                                    "Phone",
                                    controller.employeeData.value?.phone ??
                                        "Nil"),
                                rowTextsCommon(
                                    "District",
                                    controller
                                            .employeeData.value?.districtName ??
                                        "Nil"),
                                rowTextsCommon(
                                    "Designation",
                                    controller
                                            .employeeData.value?.designation ??
                                        "Nil",
                                    padding: EdgeInsets.zero),
                              ],
                            ),
                          ],
                        );
                      }),
                      Obx(() {
                        if (controller.employeeData.value?.name == null ||
                            controller.employeeData.value?.name?.isEmpty ==
                                true) {
                          return SizedBox.shrink();
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            gap2,
                            Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary, // base color
                                ),
                                children: [
                                  const TextSpan(
                                      text: "Showing route reports for "),
                                  TextSpan(
                                    text: controller.selectedMonth.value,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        color: AppColors
                                            .secondaryThem), // Red for month
                                  ),
                                  const TextSpan(text: " , "),
                                  TextSpan(
                                    text: controller.selectedYear.value,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        color: AppColors
                                            .secondaryThem), // Different color for year
                                  ),
                                ],
                              ),
                            ),
                            gap2,
                            Obx(() {
                              // Filter out items with status == 'no data'
                              final filteredList = controller.modelroutereport
                                  .where((item) =>
                                      item.status?.toLowerCase() != 'no data')
                                  .toList();

                              return ReusableListViewBuilder(
                                itemList: filteredList,
                                itemBuilder: (context, index) {
                                  var data = filteredList[index];
                                  return RoutereportListCard(
                                    model: data,
                                    status: data.status ?? "",
                                    onPress: () {
                                      Get.toNamed(
                                        Routereportoverviewdetailedscreen
                                            .routeName,
                                        arguments: {
                                          "id": data.id.toString(),
                                          "app_bar_name":
                                              "${data.routeName} - ${data.locations.toString().replaceAll('[', '').replaceAll(']', '')}",
                                        },
                                      );
                                      debugPrint("id :${data.id}");
                                    },
                                  );
                                },
                              );
                            })
                          ],
                        );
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
