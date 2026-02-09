import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_detailed_view.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/controller/rsm_sesales_overviewreport_for_individual_controller.dart';
import 'package:prabhusteels/Rsm/feature/sales_overview_report/view/rsm_sesales_overviewreport_individual_listscreen.dart';

class Rsmsesalessummaryreportdetailedviewforindividual extends StatelessWidget {
  Rsmsesalessummaryreportdetailedviewforindividual({super.key});
  static const routeName = "/rsmsesalessummaryreportdetailedviewforindividual";
  final controller = Get.put(Rsmesalesoverviewreportindividualcontrolller());
  List<String> statusList = ["Pending", "Delivered", "Dispatched"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                appBArName: controller.appBarName.value,
              );
            }),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppSpacings.marginWidth,
                      vertical: AppSpacings.marginHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTexts.fw4fz4(
                        "Select a year and month to view Sales",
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
                                  onChanged: (selectedYear) {
                                    controller
                                        .selectYearFunc(selectedYear ?? "");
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
                        return AppTexts.Subheading(
                            "${controller.selectedMonth.value},${controller.selectedYear.value}");
                      }),
                      gap2, AppTexts.Subtext(" Total Qty"),
                      gap1,
                      Obx(() {
                        return AppTexts.boldHeadingText(
                          " $rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.Modelrsmsalessummaryforindividualreport.value.employee?.totalQty.toString() ?? "")}",
                          color: AppColors.green,
                        );
                      }),
                      gap,
                      AppTexts.Subtext(" Total Sales Amount"),
                      gap1,
                      Obx(() {
                        return AppTexts.boldHeadingText(
                          " $rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.Modelrsmsalessummaryforindividualreport.value.employee?.totalSalesAmount.toString() ?? "")}",
                          color: AppColors.red,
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
                                        .Modelrsmsalessummaryforindividualreport
                                        .value
                                        .employee
                                        ?.name ??
                                    ""),
                            rowTextsCommon(
                                " Employee Code",
                                controller
                                        .Modelrsmsalessummaryforindividualreport
                                        .value
                                        .employee
                                        ?.employeeCode ??
                                    ""),
                            rowTextsCommon(
                                " Email",
                                controller
                                        .Modelrsmsalessummaryforindividualreport
                                        .value
                                        .employee
                                        ?.email ??
                                    ""),
                            rowTextsCommon(
                                " Phone",
                                controller
                                        .Modelrsmsalessummaryforindividualreport
                                        .value
                                        .employee
                                        ?.phone ??
                                    "",
                                padding: EdgeInsets.zero),
                          ],
                        );
                      }),
                      gap2,
                      // if (controller.dataModel.value.orders?.isNotEmpty == true)
                      AppTexts.fw4fz4(
                        "View total sales for this Sales.",
                      ),
                      gap2,
                      Obx(() {
                        return Column(
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemCount: controller
                                      .Modelrsmsalessummaryforindividualreport
                                      .value
                                      .orders
                                      ?.length ??
                                  0,
                              itemBuilder: (context, index) {
                                var data = controller
                                    .Modelrsmsalessummaryforindividualreport
                                    .value
                                    .orders?[index];
                                return RsmsesalessummaryreportListscreen(
                                  orderid: "OD00${data?.orderId ?? ""}",
                                  date: data?.createdAt ?? "",
                                  name: data?.dealerName ?? "",
                                  qty: data?.totalQty?.toDouble() ?? 0,
                                  amount:
                                      data?.invoiceTotal?.toStringAsFixed(2) ??
                                          "0",
                                  status: index < statusList.length
                                      ? statusList[index]
                                      : "",
                                  onTap: () {
                                    Get.toNamed(
                                      AllOrdersDetailedViewScreen.routeName,
                                      arguments: {
                                        "order_id": data?.orderId?.toString(),
                                      },
                                    );
                                  },
                                );
                              },
                            )
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
