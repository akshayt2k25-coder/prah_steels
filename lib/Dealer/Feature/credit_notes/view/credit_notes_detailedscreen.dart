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
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_detailed_view.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/controller/credit_notes_detailed_view_controller.dart';

class CreditnotesDetailedViewScreen extends StatelessWidget {
  CreditnotesDetailedViewScreen({super.key});
  static const routeName = "/creditnotesDetailedViewScreen";
  CreditnotedetailedviewController controller = Get.find();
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
                appBArName: controller.creditNoteDetail.value.orderId != null
                    ? "OD00${controller.creditNoteDetail.value.orderId}"
                    : "CO${controller.creditNoteDetail.value.creditNoteNumber ?? ''}",
              );
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  final order = controller.creditNoteDetail.value;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...(controller.creditNoteDetail.value.orderId != null
                          ? [
                              AppTexts.semiboldMediumHeading(
                                  "Credit Notes Details"),
                              gap2,
                              CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  rowTextsCommon(
                                    "Order Type",
                                    controller.creditNoteDetail.value.orderType
                                            .toString() ??
                                        "Nil",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  rowTextsCommon(
                                    "Payment Type",
                                    "${controller.creditNoteDetail.value.paymentType?.toString() ?? "Nil"}",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  rowTextsCommon(
                                    "Billing Date",
                                    "${controller.creditNoteDetail.value.billingDate?.toString() ?? "Nil"}",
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
                                  Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          AppTexts.fw4fz4("Invoice Number",
                                              fontSize: 13.sp),
                                          gap1,
                                          AppTexts.Subheading(
                                            controller.creditNoteDetail.value
                                                    .invoiceNumber
                                                    ?.toString() ??
                                                "Nil",
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.sp,
                                          ),
                                        ],
                                      ),
                                      Spacer(),
                                      AppButton(
                                        text: "Download Invoice",
                                        padding: 5,
                                        height: 25,
                                        backgroundColor:
                                            AppColors.secondaryThem,
                                        onPressed: () async {
                                          await CreditnotedetailedviewController()
                                              .exportPdfInvoice();
                                        },
                                        textStyle:
                                            AppTextStyles.appButton.copyWith(
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              gap,
                              AppTexts.semiboldMediumHeading(
                                  "Return Product Type and Quantity"),
                              gap,
                              CommonCurvedContentContainer(
                                backgroundColor: AppColors.primary,
                                children: [
                                  rowTextsCommon(
                                    "Product Name",
                                    toFirstLetterTitleCase(
                                        order.productName ?? ""),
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
                              if (order.returnProducts != null &&
                                  order.returnProducts!.isNotEmpty)
                                ...order.returnProducts!
                                    .map((ReturnProduct orderItem) {
                                  return Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Column(
                                      children: [
                                        /// PRODUCT NAME

                                        /// DURASHINE / STRUCTURA
                                        if (ProductUtils.isDurashineOrStructura(
                                            order.productCode ?? "")) ...[
                                          DurashineProductDetailCard(
                                            productType:
                                                orderItem.productType ?? "",
                                            pieces: orderItem.pieces ?? 0,
                                            tonnage: orderItem.tonnage ??
                                                orderItem.quantity ??
                                                0,
                                            price: orderItem.rate ?? 0,
                                            rupee: rupee,
                                            productCode:
                                                order.productCode ?? "",
                                          ),
                                          gap2,
                                        ]

                                        /// TATA TISCON / WIRON
                                        else ...[
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                rowthreeline("Type", "Quantity",
                                                    "Price"),
                                                TataTisconProductDetailCard(
                                                  typeName:
                                                      orderItem.productType ??
                                                          "",
                                                  quantity:
                                                      "${orderItem.quantity ?? 0}",
                                                  rate:
                                                      "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(
                                                    orderItem.rate
                                                            ?.toString() ??
                                                        "0.00",
                                                  )}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],

                                        /// TOTALS
                                      ],
                                    ),
                                  );
                                }),
                            ]
                          : []),
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Code",
                            "CO${controller.creditNoteDetail.value.creditNoteNumber.toString() ?? ""}",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Date",
                            "${controller.creditNoteDetail.value.creditNoteDate ?? ""}",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),

                          /// DURASHINE / STRUCTURA
                          if (ProductUtils.isDurashineOrStructura(
                              order.productCode ?? "")) ...[
                            rowTextsCommon(
                              "Return Pieces",
                              "${controller.creditNoteDetail.value.totalReturnQuantity?.toString() ?? ""} Pieces",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                            rowTextsCommon(
                              "Total tonnage",
                              "${controller.creditNoteDetail.value.totalReturnQuantity?.toString() ?? ""} Ton",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                          ] else
                            rowTextsCommon(
                              "Return Quantity",
                              "${controller.creditNoteDetail.value.totalReturnQuantity?.toString() ?? ""} Ton",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondary,
                              ),
                            ),
                          rowTextsCommon(
                            "Total Amount",
                            "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.creditNoteDetail.value.totalAmount?.toString() ?? "0.00")}",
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
                      gap2,
                      Row(
                        children: [
                          Container(
                            width: 160.w,
                            child: AppTexts.fw4fz4(
                                fontSize: 13.sp,
                                "Download the credit note for this order."),
                          ),
                          Spacer(),
                          AppButton(
                            text: " Get Credit Note ",
                            padding: 5,
                            height: 25,
                            backgroundColor: AppColors.secondaryThem,
                            onPressed: () async {
                              await controller.exportPdfCreditNote();
                            },
                            textStyle: AppTextStyles.appButton.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                          gap2,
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
 // Draw QR code on top right
    // PdfBarCode qrCode = PdfBarCode(
    //   type: PdfBarCodeType.qr,
    //   value: 'Your QR data here',
    //   xDimension: 2,
    //   yDimension: 2,
    // );
    // qrCode.draw(page.graphics, Offset(pageWidth - 110, startY + 30));

    // Draw 2nd row of small boxes below header