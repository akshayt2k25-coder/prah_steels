import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/accept_common_popup.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/controller/manage_order_approvals_detailedview_controller.dart';

class ManageorderDetailedViewScreen extends StatelessWidget {
  ManageorderDetailedViewScreen({super.key});
  static const routeName = "/manageorderDetailedViewScreen";
  final ManageorderapprovalsdetailedViewController controller = Get.find();
  Widget showIfValid(String? value, Widget child) {
    if (value == null || value.isEmpty || value == "No Data") {
      return SizedBox.shrink();
    }
    return child;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => CusttomCommonAppBAr(
                appBArName:
                    "OD00${controller.Manageorderapprovalsdeatiledview.value.orderId ?? ""}")),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppSpacings.marginWidth,
                      vertical: AppSpacings.marginHeight),
                  child: Obx(() {
                    final order =
                        controller.Manageorderapprovalsdeatiledview.value;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            showIfValid(
                                order.employeeDetails?.name,
                                rowTextsCommon("Employee Name",
                                    order.employeeDetails?.name ?? "No Data")),
                            showIfValid(
                                order.employeeDetails?.employeeId,
                                rowTextsCommon(
                                    "Employee ID",
                                    order.employeeDetails?.employeeId ??
                                        "No Data")),
                            showIfValid(
                                order.employeeDetails?.phone,
                                rowTextsCommon("Phone",
                                    order.employeeDetails?.phone ?? "No Data")),
                            showIfValid(
                                order.employeeDetails?.designation,
                                rowTextsCommon(
                                    "Designation",
                                    order.employeeDetails?.designation ??
                                        "No Data",
                                    padding: EdgeInsets.zero)),
                          ],
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            showIfValid(
                                order.orderType,
                                rowTextsCommon(
                                    "Order Type", order.orderType ?? "No Data",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondary,
                                    ))),
                            showIfValid(
                                order.paymentTerm,
                                rowTextsCommon("Payment Type",
                                    order.paymentTerm ?? "No Data",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondary,
                                    ))),
                            showIfValid(
                                order.billingDate,
                                rowTextsCommon("Billing Date",
                                    order.billingDate ?? "No Data",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondary,
                                    ),
                                    padding: EdgeInsets.zero)),
                          ],
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            showIfValid(
                                order.dealerDetails?.dealerCode,
                                rowTextsCommon(
                                    "Dealer Code",
                                    order.dealerDetails?.dealerCode ??
                                        "No Data")),
                            showIfValid(
                                order.dealerDetails?.dealerName,
                                rowTextsCommon(
                                    "Dealer Name",
                                    order.dealerDetails?.dealerName ??
                                        "No Data")),
                            showIfValid(
                                order.dealerDetails?.email,
                                rowTextsCommon("Email",
                                    order.dealerDetails?.email ?? "No Data")),
                            showIfValid(
                                order.dealerDetails?.phone,
                                rowTextsCommon("Phone",
                                    order.dealerDetails?.phone ?? "No Data",
                                    padding: EdgeInsets.zero)),
                          ],
                        ),
                        gap2,
                        AppTexts.Subheading("Product Type and Quantity"),
                        gap2,
                        Column(
                          children: [
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon("Product Name", "TATA TISCON",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                    padding: EdgeInsets.zero),
                              ],
                            ),
                            gap2,
                            if (ProductUtils.isDurashineOrStructura(
                                order.orderItems?.productCode ?? "")) ...[
                              ...order.orderItems!.productDetails!
                                  .map((detail) {
                                return Column(
                                  children: [
                                    DurashineProductDetailCard(
                                      productType: detail.typeName ?? "",
                                      pieces: detail.pieces ?? 0,
                                      tonnage: detail.quantity ?? 0,
                                      price: detail.rate ?? 0,
                                      rupee: rupee,
                                      productCode:
                                          order.orderItems?.productCode ?? "",
                                    ),
                                    gap2,
                                  ],
                                );
                              })
                            ] else ...[
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    rowthreeline("Type", "Quantity", "Price"),
                                    if (order.orderItems?.productDetails !=
                                            null &&
                                        order.orderItems!.productDetails!
                                            .isNotEmpty)
                                      ...order.orderItems!.productDetails!
                                          .map((detail) {
                                        return TataTisconProductDetailCard(
                                          typeName: detail.typeName ?? "",
                                          quantity: "${detail.quantity ?? 0}",
                                          rate:
                                              " ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "0.00")}",
                                        );
                                      }),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Total Quantity",
                              "${order.orderItems?.totalQuantity?.toString() ?? "0.00"} Ton",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Total Amount",
                              "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(order.totalAmount?.toString() ?? "0.00") ?? "0.00"}",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondaryThem,
                              ),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            showIfValid(
                              order.vehicleCategory?.vehicleCategoryName,
                              rowTextsCommon(
                                  "Vehicle Category",
                                  order.vehicleCategory?.vehicleCategoryName ??
                                      "No Data",
                                  padding: order.vehicleCategory
                                              ?.vehicleCategoryId
                                              .toString() ==
                                          "1"
                                      ? null
                                      : EdgeInsets.zero),
                            ),
                            showIfValid(
                                order.vehicleCategory?.vehicleNumber,
                                rowTextsCommon(
                                    "Vehicle Number",
                                    order.vehicleCategory?.vehicleNumber ??
                                        "No Data")),
                            showIfValid(
                                order.vehicleCategory?.driverName,
                                rowTextsCommon(
                                    "Driver Name",
                                    order.vehicleCategory?.driverName ??
                                        "No Data")),
                            showIfValid(
                                order.vehicleCategory?.driverPhone,
                                rowTextsCommon(
                                    "Phone",
                                    order.vehicleCategory?.driverPhone ??
                                        "No Data",
                                    padding: EdgeInsets.zero)),
                          ],
                        ),
                        gap2,
                        showIfValid(
                            order.additionalInformation,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppTexts.Subheading("Additional Information"),
                                gap2,
                                AppTexts.Subtext("Instruction"),
                                gap2,
                                AppTexts.fw4fz4(order.additionalInformation!),
                                gap2,
                              ],
                            )),
                        AppTexts.Subheading("Outstanding Balance Overview"),
                        gap2,
                        Container(
                          width: MediaQuery.of(context).size.width,
                          padding: EdgeInsets.symmetric(
                              horizontal: AppSpacings.marginWidth,
                              vertical: AppSpacings.marginHeight),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.r),
                            image: const DecorationImage(
                              image: AssetImage('asset/card.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTexts.fw4fz4("Total Outstanding Payments",
                                  fontWeight: FontWeight.w500),
                              gap1,
                              AppTexts.heading1(
                                "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(order.totalOutstandingAmount?.toString() ?? "0.00")}",
                                color: AppColors.secondaryThem.withOpacity(.7),
                              ),
                            ],
                          ),
                        ),
                        gap2,
                        if (order.orderStatus?.toString() == "Pending")
                          Row(
                            children: [
                              Expanded(
                                child: AppButton(
                                  text: "Reject",
                                  backgroundColor: AppColors.primary,
                                  textStyle: AppTextStyles.appButton.copyWith(
                                    color: AppColors.secondary,
                                  ),
                                  onPressed: () {
                                    Reject_popupCommon(onTap: (va) {
                                      controller.status("Rejected", reason: va);
                                    });
                                  },
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Expanded(
                                child: AppButton(
                                  text: "Accept",
                                  backgroundColor: AppColors.secondaryThem,
                                  onPressed: () {
                                    Accept_popupCommon(onTap: () {
                                      controller.status("Accepted");
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
