import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/order_tracking_widget.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/controller/payment_history_deatiled_controller.dart';

class PaymentHistoryDetailedViewScreen extends StatelessWidget {
  PaymentHistoryDetailedViewScreen({super.key});
  static const routeName = "/paymentHistoryDetailedViewScreen";
  PaymentMentHistoryViewController controller = Get.find();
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
                      "OD00${controller.viewOrder.value.id.toString() ?? "0"}");
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  final order = controller.viewOrder.value;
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
                            controller.viewOrder.value.orderType.toString() ??
                                "Nill",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Payment Type",
                            controller.viewOrder.value.paymentTerms?.name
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
                            controller.viewOrder.value.billingDate.toString() ??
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
                      AppTexts.semiboldMediumHeading(
                          "Product Type and Quantity"),
                      gap2,
                      if (controller.viewOrder.value.orderType == "Durashine")
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Product",
                              controller.viewOrder.value.orderType ?? "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Product Type",
                              controller.viewOrder.value.paymentTerms?.name ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Quantity Type",
                              controller.viewOrder.value.paymentTerms?.name ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Tonnage",
                              controller.viewOrder.value.paymentTerms?.name ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            AppTexts.fw4fz4("Pieces",
                                fontSize: 12.sp,
                                color: AppColors.secondary.withOpacity(.7)),
                            SizedBox(
                              height: 10.h,
                            ),
                            AppTexts.fw4fz4(
                                controller.viewOrder.value.paymentTerms?.name ??
                                    "Nil",
                                fontSize: 12.sp),
                            gap2,
                            rowTextsCommon(
                              "Price",
                              controller.viewOrder.value.paymentTerms?.name ??
                                  "Nil",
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
                                          productType: detail.typeName ?? "",
                                          pieces: detail.pieces ?? 0,
                                          tonnage: detail.tonnage ?? 0,
                                          price: detail.rate ?? 0,
                                          rupee: rupee,
                                          productCode:  orderItem?.productCode ?? "",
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
                                        if (orderItem.productDetails != null &&
                                            orderItem
                                                .productDetails!.isNotEmpty)
                                          ...orderItem.productDetails!
                                              .map((detail) {
                                            return TataTisconProductDetailCard(
                                              typeName: detail.typeName ?? "",
                                              quantity:
                                                  "${detail.quantity ?? 0}",
                                              rate:
                                                  " ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "0.00")}",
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
                                        "${controller.viewOrder.value.totalQuantity.toString() ?? "0.0"} Ton",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Paid Amount",
                                        "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.paidAmount?.toString() ?? "0.0") ?? "0"}",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.green,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Outstanding Amount",
                                        "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.outstandingPayment?.toString() ?? "0") ?? "0"}",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Total Amount",
                                        "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.invoiceTotal?.toString() ?? "0.00") ?? "0"}",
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
                                        "${orderItem.totalPieces.toString() ?? "0.0"} Ton",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Total Ton",
                                        "${orderItem.totalTon.toString() ?? "0.0"} Ton",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Paid Amount",
                                        "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.paidAmount?.toString() ?? "0.0") ?? "0"}",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.green,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Outstanding Amount",
                                        "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.outstandingPayment?.toString() ?? "0") ?? "0"}",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Total Amount",
                                        "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.invoiceTotal?.toString() ?? "0.00") ?? "0"}",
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
                      // if (controller.viewOrder.value.orderItems.isNotEmpty)
                      //   ...controller.viewOrder.value.orderItems
                      //       .map((orderItem) {
                      //     return Column(
                      //       children: [
                      //         rowthreeline("Type", "Quantity", "Price"),
                      //         if (orderItem.productDetails.isNotEmpty)
                      //           ...orderItem.productDetails.map((detail) {
                      //             return rowthreeline(
                      //               "${detail.productType}",
                      //               "${detail.quantity} Ton",
                      //               "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate.toString() ?? "0.00") ?? "0.0"}",
                      //               padding: EdgeInsets.only(bottom: 10.h),
                      //               leftTextStyle: GoogleFonts.poppins(
                      //                 fontSize: 14.sp,
                      //                 fontWeight: FontWeight.w500,
                      //                 color: AppColors.secondary,
                      //               ),
                      //               centerTextStyle: GoogleFonts.poppins(
                      //                 fontSize: 14.sp,
                      //                 fontWeight: FontWeight.w500,
                      //                 color: AppColors.secondary,
                      //               ),
                      //               rightTextStyle: GoogleFonts.poppins(
                      //                 fontSize: 16.sp,
                      //                 fontWeight: FontWeight.w500,
                      //                 color: AppColors.secondaryThem,
                      //               ),
                      //             );
                      //           }),
                      //       ],
                      //     );
                      //   }),
                      // CommonCurvedContentContainer(
                      //   backgroundColor: AppColors.primary,
                      //   children: [
                      //     rowTextsCommon(
                      //       "Total Quantity",
                      //       "${controller.viewOrder.value.totalQuantity.toString() ?? "0.0"} Ton",
                      //       rightTextStyle: GoogleFonts.poppins(
                      //         fontSize: 14.sp,
                      //         fontWeight: FontWeight.w500,
                      //         color: AppColors.secondary,
                      //       ),
                      //     ),
                      //     rowTextsCommon(
                      //       "Paid Amount",
                      //       "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.paidAmount?.toString() ?? "0.0") ?? "0"}",
                      //       rightTextStyle: GoogleFonts.poppins(
                      //         fontSize: 14.sp,
                      //         fontWeight: FontWeight.w500,
                      //         color: AppColors.green,
                      //       ),
                      //     ),
                      //     rowTextsCommon(
                      //       "Outstanding Amount",
                      //       "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.outstandingPayment?.toString() ?? "0") ?? "0"}",
                      //       rightTextStyle: GoogleFonts.poppins(
                      //         fontSize: 14.sp,
                      //         fontWeight: FontWeight.w500,
                      //         color: AppColors.secondary,
                      //       ),
                      //     ),
                      //     rowTextsCommon(
                      //       "Total Amount",
                      //       "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewOrder.value.invoiceTotal?.toString() ?? "0.00") ?? "0"}",
                      //       rightTextStyle: GoogleFonts.poppins(
                      //         fontSize: 14.sp,
                      //         fontWeight: FontWeight.w500,
                      //         color: AppColors.secondary,
                      //       ),
                      //       padding: EdgeInsets.zero,
                      //     ),
                      //   ],
                      // ),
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
                                    height: 10.h,
                                  ),
                                  AppTexts.fw4fz4(
                                    controller.viewOrder.value.invoiceNumber
                                            .toString() ??
                                        "0",
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ],
                              ),
                              Spacer(),
                              AppButton(
                                text: "Download Invoice",
                                padding: 10,
                                height: 25,
                                backgroundColor: AppColors.secondaryThem,
                              )
                            ],
                          ),
                        ],
                      ),
                      gap2,
                      AppTexts.fw4fz4(
                          "Here are the details of your selected vehicle."),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              "Vechicle Category",
                              controller
                                      .viewOrder.value.vehicle?.categoryName ??
                                  "Nill",
                              padding: controller
                                          .viewOrder.value.vehicle?.categoryId
                                          .toString() ==
                                      "1"
                                  ? null
                                  : EdgeInsets.zero),
                          if (controller.viewOrder.value.vehicle?.vehicleNumber
                                  ?.isNotEmpty ==
                              true)
                            rowTextsCommon(
                              "Vechicle Number",
                              controller
                                      .viewOrder.value.vehicle?.vehicleNumber ??
                                  "Nill",
                            ),
                          if (controller.viewOrder.value.vehicle?.driverName
                                  ?.isNotEmpty ==
                              true)
                            rowTextsCommon(
                              "Driver name",
                              controller.viewOrder.value.vehicle?.driverName ??
                                  "Nill",
                            ),
                          if (controller.viewOrder.value.vehicle?.driverPhone
                                  ?.isNotEmpty ==
                              true)
                            rowTextsCommon(
                              "Phone",
                              controller.viewOrder.value.vehicle?.driverPhone ??
                                  "Nill",
                            ),
                        ],
                      ),
                      gap2,
                      AppTexts.Subheading("Additional Information"),
                      gap2,
                      AppTexts.Subtext("Instructions"),
                      gap2,
                      AppTexts.fw4fz4(
                          controller.viewOrder.value.additionalInformation ??
                              "No information"),
                      gap2,
                      Divider(),
                      AppTexts.Subheading("Tracking ID"),
                      gap2,
                      OrderTrackingWidget(trackerData: [
                        TrackerData(
                            title: "Pending",
                            date: controller.viewOrder.value.trackingStatus
                                    ?.pendingTime ??
                                ""),
                        TrackerData(
                            title: "Dispatched",
                            date: controller.viewOrder.value.trackingStatus
                                    ?.dispatchedTime ??
                                ""),
                        TrackerData(
                            title: "In Transit",
                            date: controller.viewOrder.value.trackingStatus
                                    ?.intransitTime ??
                                ""),
                        TrackerData(
                            title: "Delivered",
                            date: controller.viewOrder.value.trackingStatus
                                    ?.deliveredTime ??
                                ""),
                      ])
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
