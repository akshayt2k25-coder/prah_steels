import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/durashine_proct_section.dart';
import 'package:prabhusteels/core/widgets/accept_common_popup.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/controller/dealer_order_request_detailed_view.dart';

class DealerappOrderRequestDetailedViewScreen extends StatelessWidget {
  DealerappOrderRequestDetailedViewScreen({super.key});
  static const routeName = "/dealerappOrderRequestDetailedViewScreen";
  DealersOrderRequestDetailedScreenController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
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
                      AppTexts.semiboldMediumHeading("Order Details"),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Order Placed by",
                            controller.viewDealerOrderRequest.value
                                    .orderPlacedBy?.name ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Designation",
                            controller.viewDealerOrderRequest.value
                                    .orderPlacedBy?.designation ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                        ],
                      ),
                      gap2,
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
                            "Customer Type",
                            controller.viewDealerOrderRequest.value
                                    .customerDetails?.customerType ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Customer Name",
                            controller.viewDealerOrderRequest.value
                                    .customerDetails?.customerName ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Phone",
                            controller.viewDealerOrderRequest.value
                                    .customerDetails?.phone ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          AppTexts.fw4fz4("Address",
                              fontSize: 12.sp,
                              color: AppColors.secondary.withOpacity(.7)),
                          SizedBox(
                            height: 10.h,
                          ),
                          AppTexts.fw4fz4(
                              controller.viewDealerOrderRequest.value
                                      .customerDetails?.address ??
                                  "Nil",
                              fontSize: 12.sp),
                          gap2,
                          rowTextsCommon(
                            "Construction Type",
                            controller.viewDealerOrderRequest.value
                                    .customerDetails?.constructionType ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Stage of construction",
                            controller.viewDealerOrderRequest.value
                                    .customerDetails?.stageOfConstruction ??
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
                      AppTexts.semiboldMediumHeading(
                          "Product Type and Quantity"),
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
                          ]),
                      gap2,
                      if (controller.viewDealerOrderRequest.value.orderType ==
                          "Durashine")
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Product",
                              controller
                                      .viewDealerOrderRequest.value.orderType ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Product Type",
                              controller.viewDealerOrderRequest.value
                                      .customerDetails?.customerType ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Quantity Type",
                              controller.viewDealerOrderRequest.value
                                      .customerDetails?.customerName ??
                                  "Nil",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Tonnage",
                              controller.viewDealerOrderRequest.value
                                      .customerDetails?.phone ??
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
                                controller.viewDealerOrderRequest.value
                                        .customerDetails?.address ??
                                    "Nil",
                                fontSize: 12.sp),
                            gap2,
                            rowTextsCommon(
                              "Price",
                              controller.viewDealerOrderRequest.value
                                      .customerDetails?.constructionType ??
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
                                ...orderItem.productDetails!.map((detail) {
                                  return rowthreeline(
                                    "${detail.productType}",
                                    "${detail.quantity} Ton",
                                    "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate != null ? detail.rate.toString() : "0.00")}",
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
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondaryThem,
                                    ),
                                    padding: EdgeInsets.only(bottom: 20.h),
                                  );
                                }),
                            ],
                          );
                        }),
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Total Quantity ",
                            controller.viewDealerOrderRequest.value
                                            .orderItems !=
                                        null &&
                                    controller.viewDealerOrderRequest.value
                                        .orderItems!.isNotEmpty
                                ? "${controller.viewDealerOrderRequest.value.orderItems![0].totalQuantity.toString() ?? "0.00"} Ton"
                                : "0.00",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Total Amount",
                            controller.viewDealerOrderRequest.value
                                        .totalAmount !=
                                    null
                                ? "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewDealerOrderRequest.value.totalAmount.toString() ?? "0") ?? "0.00"}"
                                : "0.00",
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
                      AppTexts.Subheading("Additional Information"),
                      gap2,
                      AppTexts.Subtext("Instruction"),
                      gap2,
                      AppTexts.fw4fz4(controller.viewDealerOrderRequest.value
                              .additionalInformation ??
                          "No data"),
                      gap2,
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
                                color: AppColors.secondary,
                              ),
                              onPressed: () {
                                Reject_popupCommon(onTap: (va) {
                                  controller.updateOrderStatus("Rejected",
                                      reason: va);
                                });
                              },
                            )),
                            SizedBox(
                              width: 16.w,
                            ),
                            Expanded(
                                child: AppButton(
                                    text: "Accept",
                                    backgroundColor: AppColors.secondaryThem,
                                    onPressed: () {
                                      Accept_popupCommon(onTap: () {
                                        controller
                                            .updateOrderStatus("Accepted");
                                      });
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
