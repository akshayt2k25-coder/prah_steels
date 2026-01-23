import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/utils/app_formatter.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/core/widgets/attachment/rectangular_centerIcon.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_view_controller.dart';

class OutstandingPaymentDetailedViewScreen extends StatelessWidget {
  OutstandingPaymentDetailedViewScreen({super.key});
  static const routeName = "/outstandingPaymentDetailedViewScreen";
  OutstandingpaymentdetailedscrrenController controller = Get.find();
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
                      "OD00${controller.viewdealerorderrequest.value.orderId.toString() ?? "Unknown"}");
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  final orderItems =
                      controller.viewdealerorderrequest.value.orderItems;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTexts.semiboldMediumHeading(
                          "Product and Price Information"),
                      gap2,
                      if (orderItems != null && orderItems.isNotEmpty)
                        ...orderItems.map((orderItem) {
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
                                    orderItem.productCode ?? "")) ...[
                                  ...orderItem.productDetails!.map((detail) {
                                    return Column(
                                      children: [
                                        DurashineProductDetailCard(
                                          productType: detail.typeName ?? "",
                                          pieces: detail.pieces ?? 0,
                                          tonnage: detail.ton ?? 0,
                                          price: detail.rate ?? 0,
                                          rupee: rupee,
                                          productCode:
                                              orderItem.productCode ?? "",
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
                                    orderItem.productCode ?? ""))
                                  CommonCurvedContentContainer(
                                    backgroundColor: AppColors.primary,
                                    children: [
                                      rowTextsCommon(
                                        "Total Quantity",
                                        controller.viewdealerorderrequest.value
                                                        .orderItems !=
                                                    null &&
                                                controller
                                                    .viewdealerorderrequest
                                                    .value
                                                    .orderItems!
                                                    .isNotEmpty
                                            ? "${controller.viewdealerorderrequest.value.orderItems![0].totalQuantity.toString()} Ton"
                                            : "",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Invoice Amount",
                                        controller.viewdealerorderrequest.value
                                                        .orderItems !=
                                                    null &&
                                                controller
                                                    .viewdealerorderrequest
                                                    .value
                                                    .orderItems!
                                                    .isNotEmpty
                                            ? "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewdealerorderrequest.value.outstandingPayment?.invoiceTotal.toString() ?? "0.00")}"
                                            : "",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon(
                                        "Invoice Number",
                                        controller.viewdealerorderrequest.value
                                                        .orderItems !=
                                                    null &&
                                                controller
                                                    .viewdealerorderrequest
                                                    .value
                                                    .orderItems!
                                                    .isNotEmpty
                                            ? "${controller.viewdealerorderrequest.value.outstandingPayment?.invoiceNumber.toString()} "
                                            : "",
                                        rightTextStyle: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                      rowTextsCommon("Due Date",
                                          "${controller.viewdealerorderrequest.value.outstandingPayment?.dueDate.toString() ?? "Nill"}",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondaryThem,
                                          ),
                                          padding: EdgeInsets.zero),
                                    ],
                                  )
                                else
                                  Column(
                                    children: [
                                      CommonCurvedContentContainer(
                                        backgroundColor: AppColors.primary,
                                        children: [
                                          rowTextsCommon(
                                            "Total Pieces",
                                            controller.viewdealerorderrequest
                                                            .value.orderItems !=
                                                        null &&
                                                    controller
                                                        .viewdealerorderrequest
                                                        .value
                                                        .orderItems!
                                                        .isNotEmpty
                                                ? "${controller.viewdealerorderrequest.value.orderItems![0].totalPieces.toString()} Ton"
                                                : "",
                                            rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.secondary,
                                            ),
                                          ),
                                          rowTextsCommon(
                                            "Total Ton",
                                            controller.viewdealerorderrequest
                                                            .value.orderItems !=
                                                        null &&
                                                    controller
                                                        .viewdealerorderrequest
                                                        .value
                                                        .orderItems!
                                                        .isNotEmpty
                                                ? "${controller.viewdealerorderrequest.value.orderItems![0].totalTon.toString()} Ton"
                                                : "",
                                            rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.secondary,
                                            ),
                                          ),
                                          rowTextsCommon(
                                            "Invoice Amount",
                                            controller.viewdealerorderrequest
                                                            .value.orderItems !=
                                                        null &&
                                                    controller
                                                        .viewdealerorderrequest
                                                        .value
                                                        .orderItems!
                                                        .isNotEmpty
                                                ? "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewdealerorderrequest.value.outstandingPayment?.invoiceTotal.toString() ?? "0.00")}"
                                                : "",
                                            rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.secondary,
                                            ),
                                          ),
                                          rowTextsCommon(
                                            "Invoice Number",
                                            controller.viewdealerorderrequest
                                                            .value.orderItems !=
                                                        null &&
                                                    controller
                                                        .viewdealerorderrequest
                                                        .value
                                                        .orderItems!
                                                        .isNotEmpty
                                                ? "${controller.viewdealerorderrequest.value.outstandingPayment?.invoiceNumber.toString()} "
                                                : "",
                                            rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.secondary,
                                            ),
                                          ),
                                          rowTextsCommon("Due Date",
                                              "${controller.viewdealerorderrequest.value.outstandingPayment?.dueDate.toString() ?? "Nill"}",
                                              rightTextStyle:
                                                  GoogleFonts.poppins(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.secondaryThem,
                                              ),
                                              padding: EdgeInsets.zero),
                                        ],
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          );
                        }),
                      gap2,
                      AppTexts.semiboldMediumHeading("Dealer Information"),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Dealer code",
                            controller.viewdealerorderrequest.value.dealer?.code
                                    .toString() ??
                                "",
                          ),
                          rowTextsCommon(
                            "Dealer name",
                            controller.viewdealerorderrequest.value.dealer?.name
                                    .toString() ??
                                "",
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      gap2,
                      AppTexts.semiboldMediumHeading("Payment Summary"),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Billing Date",
                            controller.viewdealerorderrequest.value.billingDate
                                    .toString() ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Paid Amount",
                            "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewdealerorderrequest.value.outstandingPayment?.paidAmount.toString() ?? "0.00")}",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                          rowTextsCommon(
                            "Outstanding Amount",
                            "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewdealerorderrequest.value.outstandingPayment?.outstandingAmount.toString() ?? "0.00")}",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondaryThem,
                            ),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      gap2,
                      ReusableListViewBuilder(
                          itemList: controller.viewdealerorderrequest.value
                                  .commitmentData ??
                              [],
                          isDivider: false,
                          itemBuilder: (context, index) {
                            return Obx(() {
                              return Column(
                                children: [
                                  CommonCurvedContentContainer(
                                      backgroundColor: AppColors.primary,
                                      children: [
                                        rowTextsCommon(
                                          "Committed Date",
                                          controller
                                                  .viewdealerorderrequest
                                                  .value
                                                  .commitmentData?[index]
                                                  .committedDate ??
                                              "",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondary,
                                          ),
                                        ),
                                        rowTextsCommon(
                                          "Amount",
                                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(controller.viewdealerorderrequest.value.commitmentData?[index].committedAmount.toString() ?? "")}",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondary,
                                          ),
                                          padding: EdgeInsets.zero,
                                        ),
                                      ]),
                                  gap2,
                                ],
                              );
                            });
                          }),
                      Text.rich(
                        TextSpan(
                          text:
                              "You can add a payment commitment for this order by clicking ",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: "'Add Commitment'",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: AppColors.secondaryThem,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  if (controller.totalCalcValue <=
                                      (controller
                                              .viewdealerorderrequest
                                              .value
                                              .outstandingPayment
                                              ?.outstandingAmount
                                              ?.toDouble() ??
                                          0.0)) {
                                    controller.isAddCommitmentVisible.value =
                                        true;
                                  } else {
                                    AppDialog.showSnackBar('Error',
                                        "Your Outstandi amount reached");
                                  }
                                },
                            ),
                            TextSpan(
                              text: ".",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      gap2,
                      Obx(() => controller.isAddCommitmentVisible.value
                          ? add_commitement()
                          : SizedBox()),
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

Widget add_commitement() {
  final OutstandingpaymentdetailedscrrenController controller = Get.find();
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PopUpDateFormField(
              format: DateFormat('dd/MM/yyyy'),
              controller: controller.committeddateController,
              label: "Committed Date ",
              onSaved: (newValue) {},
              enable: true,
            ),
            gap2,
            NewInputCard(
              label: "Enter Amount ",
              showValidator: true,
              formatter: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This is a mandatory field';
                } else if (!controller.isUnderTotalOutstanding()) {
                  return "Your Outstanding amount reached";
                }
                return null;
              },
              textInputFormatter: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
              ],
              prefixIcon: RectangularCentericon(
                isIcon: true,
                icon: Icons.currency_rupee_rounded,
              ),
              validatorMessage: "Please enter Amount",
              controller: controller.amountController,
              title: " Amount ",
              height: 30,
            ),
            gap2,
            // Row(
            //   children: [
            //     Expanded(
            //       child: AppButton(
            //         height: 30,
            //         text: "Cancel",
            //         backgroundColor: AppColors.white,
            //         textStyle: AppTextStyles.appButton.copyWith(
            //           color: AppColors.secondary,
            //         ),
            //         onPressed: () {
            //           controller.clear();
            //           controller.commitMentList.refresh();
            //         },
            //       ),
            //     ),
            //     Expanded(
            //       child: AppButton(
            //         height: 30,
            //         text: "Update",
            //         backgroundColor: AppColors.secondaryThem,
            //         onPressed: () {
            //           if (controller.formKey.currentState!.validate()) {
            //             controller.commitMentList.refresh();
            //           }
            //         },
            //       ),
            //     ),
            //   ],
            // ),
            AppButton(
              text: "Submit",
              backgroundColor: AppColors.secondaryThem,
              onPressed: () {
                controller.addCommitMentList();
                // controller.send();
                // controller.commitMentList.clear();
                // controller.commitMentList.refresh();
              },
              textStyle: AppTextStyles.appButton.copyWith(
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
