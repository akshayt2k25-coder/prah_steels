import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/activity/controller/view_activityController.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';

class PreviewActivityScreen extends StatelessWidget {
  PreviewActivityScreen({super.key});
  static const routeName = "/activitypreview";
  late final _controller = Get.find<ViewActivityController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                appBArName:
                    "${_controller.viewActivity.value.activityType?.name ?? "Unknown"}",
              );
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacings.marginWidth,
                  vertical: AppSpacings.marginHeight,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTexts.heading("Activity Details", fontSize: 16.sp),
                    gap2,
                    CommonCurvedContentContainer(
                      backgroundColor: AppColors.primary,
                      children: [
                        rowTextsCommon(
                            "Activity ID",
                            _controller.viewActivity.value.activityType?.id
                                        .toString() ==
                                    null
                                ? ""
                                : "ACTVT000${_controller.viewActivity.value.activityType?.id.toString() ?? ""}",
                            rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                color: AppColors.secondary,
                                fontWeight: FontWeight.w400)),
                        rowTextsCommon(
                            "Activity Type",
                            _controller.viewActivity.value.activityType?.name ??
                                "Nil",
                            rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                color: AppColors.secondary,
                                fontWeight: FontWeight.w400)),
                        rowTextsCommon(
                            "Assigned Date",
                            AppFormatter.formatDate(_controller
                                    .viewActivity.value.assignedDate
                                    .toString() ??
                                "Nil"),
                            rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                color: AppColors.secondary,
                                fontWeight: FontWeight.w400)),
                        rowTextsCommon(
                            "Due Date",
                            AppFormatter.formatDate(_controller
                                    .viewActivity.value.dueDate
                                    .toString() ??
                                "No Date"),
                            rightTextStyle: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                color: AppColors.secondary,
                                fontWeight: FontWeight.w400),
                            padding: EdgeInsets.zero),
                      ],
                    ),
                    gap2,
                    AppTexts.Subtext("Instructions"),
                    gap2,
                    AppTexts.fw4fz4(
                        _controller.viewActivity.value.instructions ?? ""),
                    gap2,
                    AppTexts.heading("Dealer Details", fontSize: 16.sp),
                    gap2,
                    CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              "Dealer Name",
                              _controller
                                      .viewActivity.value.dealer?.dealerName ??
                                  "Nil"),
                          rowTextsCommon(
                            "Phone",
                            _controller.viewActivity.value.dealer?.phone ??
                                "Nil",
                          ),
                          rowTextsCommon(
                            "Email",
                            _controller.viewActivity.value.dealer?.email ??
                                "Nil",
                          ),
                          AppTexts.fw4fz4("Address",
                              fontSize: 14.sp,
                              color: AppColors.secondary.withOpacity(.7)),
                          SizedBox(
                            height: 8.h,
                          ),
                          AppTexts.fw4fz4(
                              _controller.viewActivity.value.dealer?.address ??
                                  "Nil"),
                        ]),
                    gap2,
                    AppTexts.heading("Record Visit Details", fontSize: 16.sp),
                    gap2,
                    CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          if (_controller.questionInputs.isNotEmpty)
                            ..._controller.questionInputs.map((input) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  rowTextsCommon(input.question ?? "","",
                                      padding: EdgeInsets.zero),
                                  AppTexts.fw4fz4(input.activityInput ?? ""),
                                  gap1,
                                ],
                              );
                            }),
                          // gap2,
                          if (_controller.selectedImages.value.isNotEmpty ==
                              true)
                            AttachmentViewWidget(
                                imageList:
                                    _controller.selectedImages.value ?? []),
                          gap2,
                          AppTexts.Subtext(
                            "Remark",
                          ),
                          gap2,
                          AppTexts.Subtext(
                            _controller.remarksController.text ?? "nill",
                            fontWeight: FontWeight.w500,
                          ),
                        ]),
                    gap2,
                    AppButton(
                      text: "Submit",
                      backgroundColor: AppColors.secondaryThem,
                      onPressed: () {
                        _controller.updateActivity();
                      },
                    )
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
