import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/controller/credit_notes_controller.dart';

class CreatenotesListScreen extends StatelessWidget {
  final Function? onTap;
  final Modeldealercreatenote? model;
  const CreatenotesListScreen({super.key, this.onTap, this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Column(
        children: [
          Row(
            children: [
              AppTexts.heading("Date",
                  fontSize: 12.sp, fontWeight: FontWeight.w400),
              const Spacer(),
              AppTexts.heading(model?.date.toString() ?? "",
                  fontSize: 12.sp, fontWeight: FontWeight.w400),
            ],
          ),
          SizedBox(
            height: 4.h,
          ),
          Row(
            children: [
              AppTexts.heading("Create Note Number",
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondary.withOpacity(.7)),
              const Spacer(),
              AppTexts.heading("Credit Total amount",
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.secondaryThem),
            ],
          ),
          SizedBox(
            height: 4.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTexts.heading("CO${model?.creditNoteNumber.toString() ?? ""}",
                  fontSize: 14.sp, fontWeight: FontWeight.w400),
              const Spacer(),
              AppTexts.heading(
                  "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(model?.totalRowAmount?.toStringAsFixed(2) ?? "0.00")}",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondaryThem.withOpacity(.7)),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              model?.orderId != null
                  ? AppTexts.heading("Order ID ",
                      fontSize: 16.sp, fontWeight: FontWeight.w500)
                  : SizedBox.shrink(), // renders nothing
              Spacer(),
              model?.invoiceNumber != null
                  ? AppTexts.heading(
                      "Invoice Number",
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondary.withOpacity(.7),
                    )
                  : SizedBox.shrink(),
              const Spacer(),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              model?.orderId != null
                  ? AppTexts.heading("OD00${model!.orderId}",
                      fontSize: 16.sp, fontWeight: FontWeight.w500)
                  : SizedBox.shrink(), 
              Spacer(),
              model?.invoiceNumber != null
                  ? AppTexts.heading(
                      model!.invoiceNumber.toString(),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    )
                  : SizedBox.shrink(), 
            ],
          ),
          model?.orderId == null
              ? Container(
                  color: AppColors.hintTextGrey.withOpacity(.2),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Container(
                          width: 160.w,
                          child: AppTexts.fw4fz4(
                            fontSize: 13.sp,
                            "Download the credit note for this order.",
                          ),
                        ),
                        Spacer(),
                        AppButton(
                          text: " Get Credit Note ",
                          padding: 5,
                          height: 25,
                          backgroundColor: AppColors.secondaryThem,
                          onPressed: () async {
                            final creditNoteNumber =
                                model?.creditNoteNumber?.toString() ?? "";
                            final date = model?.date?.toString() ?? "";
                            if (creditNoteNumber.isNotEmpty &&
                                date.isNotEmpty) {
                              await CreditnoteController().createCreditNotePdf(
                                creditNoteNumber: creditNoteNumber,
                                date: date,
                              );
                            } else {
                              debugPrint("Missing credit note number or date.");
                            }
                          },
                          textStyle: AppTextStyles.appButton.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
