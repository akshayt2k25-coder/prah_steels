import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/controller/dealer_outstanding_payment_detailed_controller.dart';

class DealerOutstandingPaymentDetailedViewScreen extends StatelessWidget {
  DealerOutstandingPaymentDetailedViewScreen({super.key});
  static const routeName = "/dealerOutstandingPaymentDetailedViewScreen";
  DealerOutstandingPaymentDetailedScreenController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                  appBArName:
                      "OD00${controller.outstandingPaymentDetail.value.id.toString() ?? "Unknown"}");
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  final order = controller.outstandingPaymentDetail.value;
                  return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTexts.fw4fz4(
                            "Here are your order details. Shows items, price, and status. Track updates easily!"),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Order Type",
                              controller
                                      .outstandingPaymentDetail.value.orderType
                                      .toString() ??
                                  "Nill",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Payment Type",
                              controller.outstandingPaymentDetail.value
                                      .paymentTerms?.name
                                      .toString() ??
                                  "Nill",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Billing Date",
                              controller.outstandingPaymentDetail.value
                                      .billingDate
                                      .toString() ??
                                  "Nill",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                        gap2,
                        AppTexts.semiboldMediumHeading("Product Information"),
                        gap2,
                        if (order.orderItems != null &&
                            order.orderItems!.isNotEmpty)
                          ...order.orderItems!.map((orderItem) {
                            return Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Column(
                                children: [
                                  CommonCurvedContentContainer(
                                    backgroundColor: AppColors.primary,
                                    children: [
                                      rowTextsCommon(
                                          "Product Name",
                                          toFirstLetterTitleCase(
                                              orderItem.productName ?? ""),
                                          rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.secondary),
                                          padding: EdgeInsets.zero),
                                    ],
                                  ),
                                  gap2,
                                  if (ProductUtils.isDurashineOrStructura(
                                      orderItem?.productCode ?? "")) ...[
                                    ...orderItem.productDetails!.map((detail) {
                                      return Column(
                                        children: [
                                          DurashineProductDetailCard(
                                            productType:
                                                detail.productType ?? "",
                                            pieces: detail.pieces ?? 0,
                                            tonnage: detail.tonnage ?? 0,
                                            price: detail.rate ?? 0,
                                            rupee: rupee,
                                            productCode:
                                                orderItem?.productCode ?? "",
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
                                          rowthreeline(
                                              "Type", "Quantity", "Price"),
                                          if (orderItem.productDetails !=
                                                  null &&
                                              orderItem
                                                  .productDetails!.isNotEmpty)
                                            ...orderItem.productDetails!
                                                .map((detail) {
                                              return TataTisconProductDetailCard(
                                                typeName:
                                                    detail.productType ?? "",
                                                quantity:
                                                    "${detail.quantity ?? 0}",
                                                rate:
                                                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toStringAsFixed(2) ?? "0.00")}",
                                              );
                                            }),
                                        ],
                                      ),
                                    ),
                                  ],
                                  if (ProductUtils.isTataTisconOrWiron(
                                      orderItem?.productCode ?? "")) ...[
                                    CommonCurvedContentContainer(
                                      backgroundColor: AppColors.primary,
                                      children: [
                                        rowTextsCommon(
                                          "Total Quantity",
                                          "${orderItem.totalQuantity.toString() ?? "Nil"} Ton",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondary,
                                          ),
                                        ),
                                        rowTextsCommon(
                                          "Invoice Amount",
                                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.outstandingPaymentDetail.value.outstandingPayments?.invoiceAmount.toString() ?? "0.00")}",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondaryThem,
                                          ),
                                        ),
                                        rowTextsCommon(
                                          "Due Date",
                                          controller
                                                  .outstandingPaymentDetail
                                                  .value
                                                  .outstandingPayments
                                                  ?.dueDate
                                                  .toString() ??
                                              "Nil",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondary,
                                          ),
                                          padding: EdgeInsets.zero,
                                        ),
                                      ],
                                    ),
                                  ] else
                                    CommonCurvedContentContainer(
                                      backgroundColor: AppColors.primary,
                                      children: [
                                        rowTextsCommon(
                                          "Total Pieces",
                                          "${orderItem.totalPieces.toString() ?? "Nil"} Ton",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondary,
                                          ),
                                        ),
                                        rowTextsCommon(
                                          "Total Tonnage",
                                          "${orderItem.totalTon.toString() ?? "Nil"} Ton",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondary,
                                          ),
                                        ),
                                        rowTextsCommon(
                                          "Invoice Amount",
                                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.outstandingPaymentDetail.value.outstandingPayments?.invoiceAmount.toString() ?? "0.00")}",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondaryThem,
                                          ),
                                        ),
                                        rowTextsCommon(
                                          "Due Date",
                                          controller
                                                  .outstandingPaymentDetail
                                                  .value
                                                  .outstandingPayments
                                                  ?.dueDate
                                                  .toString() ??
                                              "Nil",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondary,
                                          ),
                                          padding: EdgeInsets.zero,
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            );
                          }),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTexts.fw4fz4("Invoice Number",
                                        fontSize: 13.sp),
                                    SizedBox(
                                      height: 8.h,
                                    ),
                                    AppTexts.Subheading(
                                        controller
                                                .outstandingPaymentDetail
                                                .value
                                                .outstandingPayments
                                                ?.invoiceNumber
                                                .toString() ??
                                            "",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp),
                                  ],
                                ),
                                Spacer(),
                                AppButton(
                                  text: "Download Invoice",
                                  padding: 5,
                                  height: 25,
                                  backgroundColor: AppColors.secondaryThem,
                                )
                              ],
                            ),
                          ],
                        ),
                        gap2,
                        AppTexts.semiboldMediumHeading("Payment Summary"),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            if (controller.outstandingPaymentDetail.value
                                        .paymentSummary?.payments !=
                                    null &&
                                controller.outstandingPaymentDetail.value
                                        .paymentSummary?.payments!.isNotEmpty ==
                                    true)
                              ...controller.outstandingPaymentDetail.value
                                  .paymentSummary!.payments!
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                final index = entry.key;
                                final payment = entry.value;
                                return Column(
                                  children: [
                                    rowTextsCommon(
                                      "Payment Date",
                                      "${payment.paymentDate} ",
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                    ),
                                    rowTextsCommon(
                                      "Paid Amount",
                                      "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(payment.paymentAmount?.toString() ?? "0.00")} ",
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                    ),
                                    // Add Divider only if it's not the last item
                                    if (index !=
                                        controller
                                                .outstandingPaymentDetail
                                                .value
                                                .paymentSummary!
                                                .payments!
                                                .length -
                                            1)
                                      Divider(),
                                  ],
                                );
                              }),
                            rowTextsCommon(
                              "Outstanding Amount",
                              "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.outstandingPaymentDetail.value.paymentSummary?.totalOutstandingAmount.toString() ?? "0.00")} ",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                        gap2,
                        if (controller.outstandingPaymentDetail.value
                                    .outstandingPayments?.commitments !=
                                null &&
                            controller
                                    .outstandingPaymentDetail
                                    .value
                                    .outstandingPayments
                                    ?.commitments
                                    ?.isNotEmpty ==
                                true) ...[
                          AppTexts.semiboldMediumHeading(
                              "Commitment Information"),
                          gap2,
                          CommonCurvedContentContainer(
                            backgroundColor: AppColors.red.withOpacity(.25),
                            children: [
                              if (controller.outstandingPaymentDetail.value
                                          .outstandingPayments !=
                                      null &&
                                  controller
                                      .outstandingPaymentDetail
                                      .value
                                      .outstandingPayments!
                                      .commitments!
                                      .isNotEmpty)
                                ...controller.outstandingPaymentDetail.value
                                    .outstandingPayments!.commitments!
                                    .map((outstandingPayments) {
                                  return Column(
                                    children: [
                                      rowTextsCommon(
                                        "Committed date",
                                        "${outstandingPayments.committedDate} ",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Amount",
                                        "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(outstandingPayments.committedAmount?.toString() ?? "0.00")} ",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ],
                                  );
                                })
                            ],
                          )
                        ]
                      ]);
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
