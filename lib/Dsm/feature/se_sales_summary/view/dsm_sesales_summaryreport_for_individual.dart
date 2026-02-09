import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_detailed_view.dart';
import 'package:prabhusteels/Se/feature/target_achievement/widget/year_widget.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/controller/dsm_sesales_summaryreport_for_individual_controller.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/view/dsm_sesales_summaryreport_individual_list_screen.dart';

class Dsmsesalessummaryreportdetailedviewforindividual extends StatelessWidget {
  Dsmsesalessummaryreportdetailedviewforindividual({super.key});
  static const routeName = "/dsmsesalessummaryreportdetailedviewforindividual";
  final controller = Get.put(SesalesIndividualcontrolller());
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
                    children: [
                      AppTexts.fw4fz4(
                        "Select a year and month to view Sales.",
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
                            "${controller.selectedMonth.value}, ${controller.selectedYear.value}");
                      }),
                      gap2,
                      AppTexts.Subtext("Total Qty"),
                      gap,
                      Obx(() {
                        return AppTexts.boldHeadingText(
                          "${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.qty.value.toString())}",
                          color: AppColors.green,
                        );
                      }),
                      gap1,
                      AppTexts.Subtext("Total Sales Amount"),
                      gap,
                      Obx(() {
                        return AppTexts.boldHeadingText(
                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.amount.value.toString())}",
                          color: AppColors.red,
                        );
                      }),
                      Divider(),
                      gap1,
                      AppTexts.Subheading("Basic Information"),
                      gap2,
                      Obx(() {
                        return CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                                " Employee Name",
                                controller
                                        .Modeldsmsalessummaryforindividualreport
                                        .value
                                        .employee
                                        ?.name ??
                                    ""),
                            rowTextsCommon(
                                " Employee Code",
                                controller
                                        .Modeldsmsalessummaryforindividualreport
                                        .value
                                        .employee
                                        ?.employeeCode ??
                                    ""),
                            rowTextsCommon(
                                " Email",
                                controller
                                        .Modeldsmsalessummaryforindividualreport
                                        .value
                                        .employee
                                        ?.email ??
                                    ""),
                            rowTextsCommon(
                                " Phone",
                                controller
                                        .Modeldsmsalessummaryforindividualreport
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
                        "View total sales for this Employee.",
                      ),
                      gap2,
                      Obx(() {
                        debugPrint(controller
                            .Modeldsmsalessummaryforindividualreport.value
                            .toString());
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacings.marginWidth,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const ScrollPhysics(),
                                itemCount: controller
                                        .Modeldsmsalessummaryforindividualreport
                                        .value
                                        .orders
                                        ?.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  final data = controller
                                      .Modeldsmsalessummaryforindividualreport
                                      .value
                                      .orders![index];

                                  return DsmsesalessummaryreportListscreen(
                                    name: data.dealerName ?? "",
                                    date: data.createdAt ?? "",
                                    orderid: "OD00${data.orderId}",
                                    qty: data.totalQty?.toDouble() ?? 0,
                                    amount:
                                        data.invoiceTotal?.toString() ?? "0",
                                    status: index < statusList.length
                                        ? statusList[index]
                                        : "",
                                    onTap: () {
                                      Get.toNamed(
                                        AllOrdersDetailedViewScreen.routeName,
                                        arguments: {
                                          "order_id": data.orderId.toString(),
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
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
