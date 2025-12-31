import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/Core/widgets/app_texts.dart';
import 'package:prabhusteels/Core/constants/app_styles.dart';
import 'package:prabhusteels/Core/utils/app_formatter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/widgets/app_button.dart';
import 'package:prabhusteels/Core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/controller/dealer_order_request_view_controller.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/view/dealer_order_request_accept_reject_popovermenu.dart';

class DealerOrderRequestDetailedViewScreen extends StatelessWidget {
  DealerOrderRequestDetailedViewScreen({super.key});
  static const routeName = "/orderRequestDetailedViewScreen";
  DealerOrderRequestDetailedController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                  leadingPress: () {
                    Get.back(result: true);
                  },
                  appBArName:
                      "OD00${controller.viewDealerOrderRequest.value.id.toString() ?? "Unknown"}");
            }),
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
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Order Type",
                            controller.viewDealerOrderRequest.value.orderType ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Payment Type",
                            controller
                                    .viewDealerOrderRequest.value.paymentTerm ??
                                "",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Billing Date",
                            controller
                                    .viewDealerOrderRequest.value.billingDate ??
                                "",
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

                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Dealer code",
                            controller
                                    .viewDealerOrderRequest.value.dealerCode ??
                                "",
                          ),
                          rowTextsCommon(
                            "Dealer name",
                            controller
                                    .viewDealerOrderRequest.value.dealerName ??
                                "",
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      gap2,
                      AppTexts.semiboldMediumHeading(
                        "Product Type and Quantity",
                      ),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon("Product Name ", "TATA TISCON",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                              padding: EdgeInsets.zero),
                        ],
                      ),
                      gap2,
                      if (controller.viewDealerOrderRequest.value.orderItems !=
                              null &&
                          controller.viewDealerOrderRequest.value.orderItems!
                              .isNotEmpty)
                        ...controller.viewDealerOrderRequest.value.orderItems!
                            .map((orderItem) {
                          return Column(
                            children: [
                              rowthreeline("Type", "Quantity", "Price"),
                              if (orderItem.productDetails != null &&
                                  orderItem.productDetails!.isNotEmpty)
                                ...orderItem.productDetails!.map((order) {
                                  return rowthreeline(
                                    "${order.typeName}",
                                    "${order.quantity} Ton",
                                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(order.rate.toString() ?? "0.00")} ",
                                    leftTextStyle: GoogleFonts.poppins(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                    centerTextStyle: GoogleFonts.poppins(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondaryThem,
                                    ),
                                    padding: EdgeInsets.only(bottom: 10.h),
                                  );
                                }),
                            ],
                          );
                        }),
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Total Quantity",
                            controller.viewDealerOrderRequest.value
                                            .orderItems !=
                                        null &&
                                    controller.viewDealerOrderRequest.value
                                        .orderItems!.isNotEmpty
                                ? "${controller.viewDealerOrderRequest.value.orderItems![0].totalQuantity.toString()} Ton"
                                : "",
                          ),
                          rowTextsCommon("Total Amount",
                              "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewDealerOrderRequest.value.totalAmount?.toString() ?? "0.00")}",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondaryThem,
                              ),
                              padding: EdgeInsets.zero),
                        ],
                      ),
                      gap2,
                      greyContentText(
                        "Here are the details of your selected vehicle.",
                      ),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              "Vechicle Category ",
                              controller.viewDealerOrderRequest.value
                                      .vehicleCategory ??
                                  "",
                              padding: controller.viewDealerOrderRequest.value
                                          .vehicleCategory !=
                                      "Own Vehicle"
                                  ? null
                                  : EdgeInsets.zero),
                          if (controller.viewDealerOrderRequest.value
                                  .vehicleNumber?.isNotEmpty ==
                              true)
                            rowTextsCommon(
                              "Vechicle Number ",
                              controller.viewDealerOrderRequest.value
                                      .vehicleNumber ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                          if (controller.viewDealerOrderRequest.value.driverName
                                  ?.isNotEmpty ==
                              true)
                            rowTextsCommon(
                              "Dealer Name ",
                              controller.viewDealerOrderRequest.value
                                      .driverName ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                          if (controller.viewDealerOrderRequest.value
                                  .driverPhone?.isNotEmpty ==
                              true)
                            rowTextsCommon(
                                "Phone ",
                                controller.viewDealerOrderRequest.value
                                        .driverPhone ??
                                    "Nil",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                                padding: EdgeInsets.zero),
                        ],
                      ),
                      gap2,
                      AppTexts.Subheading("Additional Information"),
                      gap2,
                      AppTexts.Subtext(
                        "Instructions",
                      ),
                      gap2,
                      AppTexts.Subtext(
                        controller.viewDealerOrderRequest.value
                                .additionalInformation ??
                            "",
                      ),
                      gap2,
                      AppTexts.Subheading("Outstanding Balance Overview"),
                      gap2,
                      Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.symmetric(
                            horizontal: AppSpacings.marginWidth,
                            vertical: AppSpacings.marginHeight),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                          image: DecorationImage(
                            image: AssetImage(
                                'asset/card.png'), // Replace with your image path
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppTexts.fw4fz4("Total Outstanding Payments",
                                    fontWeight: FontWeight.w500),
                                SizedBox(height: 10.h),
                                AppTexts.heading1(
                                  "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewDealerOrderRequest.value.totalOutstandingPayments?.toString() ?? "0.00")}",
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      gap2,
                      if (controller.viewDealerOrderRequest.value.status
                              .toString() ==
                          "Pending")
                        Row(
                          children: [
                            Expanded(
                                child: AppButton(
                              text: "Send for Approval",
                              backgroundColor: AppColors.primary,
                              textStyle: AppTextStyles.appButton.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.secondary,
                              ),
                              onPressed: () {
                                controller
                                    .sendForApprovals(controller.selectedId);
                              },
                            )),
                          ],
                        ),
                      gap2,

                      // CommonCurvedContentContainer(
                      //   children: [
                      //     Row(
                      //       children: [
                      //         RoundCheckbox(
                      //           text: "Target",
                      //           onChanged: (p0) {},
                      //         ),
                      //         SizedBox(
                      //           width: 20.w,
                      //         ),
                      //         RoundCheckbox(
                      //           text: "Project",
                      //           onChanged: (p0) {},
                      //         ),
                      //       ],
                      //     ),

                      //   ],
                      // ),
                      if (controller.viewDealerOrderRequest.value.status
                              .toString() ==
                          "Pending")
                        Row(
                          children: [
                            Expanded(
                                child: AppButton(
                              text: "Reject",
                              backgroundColor: AppColors.primary,
                              textStyle: AppTextStyles.appButton.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.secondary,
                              ),
                              onPressed: () {
                                Reject_popup(controller.selectedId);
                              },
                            )),
                            SizedBox(
                              width: 16.w,
                            ),
                            Expanded(
                                child: AppButton(
                                    text: "Accept",
                                    textStyle: TextStyle(
                                        fontSize: 14.sp,
                                        color: AppColors.white),
                                    backgroundColor: AppColors.secondaryThem,
                                    onPressed: () {
                                      Accept_popup(controller.selectedId);
                                    })),
                          ],
                        ),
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
