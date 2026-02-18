import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/status_button.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';
import 'package:prabhusteels/Se/feature/activity/controller/view_activityController.dart';

class EventTimeDetailedviewScreen extends StatefulWidget {
  const EventTimeDetailedviewScreen({super.key});
  static const routeName = "/eventTimeDetailedView";

  @override
  State<EventTimeDetailedviewScreen> createState() =>
      _EventTimeDetailedviewScreenState();
}

class _EventTimeDetailedviewScreenState
    extends State<EventTimeDetailedviewScreen> {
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
                child: Obx(() {
                  return Form(
                    key: _controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            AppTexts.fw4fz4("Activity Status"),
                            Spacer(),
                            StatusButoon(
                                text: _controller.viewActivity.value.status ??
                                    "Pending",
                                backgroundColor:
                                    _controller.viewActivity.value.status ==
                                            "Pending"
                                        ? AppColors.orange.withOpacity(.1)
                                        : AppColors.green.withOpacity(.1),
                                textColor:
                                    _controller.viewActivity.value.status ==
                                            "Pending"
                                        ? AppColors.orange
                                        : AppColors.green)
                          ],
                        ),
                        gap2,
                        if (_controller.viewActivity.value.status ==
                            "Completed") ...[
                          Row(
                            children: [
                              AppTexts.fw4fz4("Completed Date"),
                              Spacer(),
                              AppTexts.fw4fz4(
                                  formattedDate(_controller
                                          .viewActivity.value.completedDate
                                          .toString() ??
                                      ""),
                                  fontSize: 12.sp),
                            ],
                          ),
                          gap2,
                        ],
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
                                _controller.viewActivity.value.activityType
                                        ?.name ??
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
                                  _controller.viewActivity.value.dealer
                                          ?.dealerName ??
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
                              AppTexts.fw4fz4(_controller
                                      .viewActivity.value.dealer?.address ??
                                  "Nil"),
                            ]),
                        gap2,
                        AppTexts.heading("Record Visit Details",
                            fontSize: 16.sp),
                        if (_controller.viewActivity.value.status ==
                            "Pending") ...[
                          SizedBox(
                            height: 10.h,
                          ),
                          Column(
                            children: _controller.viewActivity.value
                                    .activityType?.questionLabels
                                    .map((label) {
                                  if (label.type == 'text') {
                                    return NewInputCard(
                                      controller: _controller
                                          .getTextController(label.id),
                                      title: label.labelName,
                                      height: 20.h,
                                      showValidator: true,
                                      validatorMessage: "Enter your answer",
                                      label: 'Enter your answer',
                                    );
                                  } else if (label.type == 'select') {
                                    List<String> options =
                                        label.labelOptions.split(',');
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          CustomDropDownWidget<String>(
                                            title: label.labelName,
                                            suffixIconData:
                                                Icons.keyboard_arrow_down,
                                            getItemTAble: (String ak) => ak,
                                            hintText: "Select",
                                            isValidator: true,
                                            onSuffixIcon: () {},
                                            onChanged: (String? va) {
                                              if (va != null) {
                                                _controller
                                                        .selectedDropdownValues[
                                                    label.id] = va;
                                              }
                                            },
                                            itemList:
                                                label.labelOptions.split(','),
                                            selectedItem: _controller
                                                    .selectedDropdownValues[
                                                label.id],
                                          ),
                                        ],
                                      ),
                                    );
                                  } else {
                                    return SizedBox();
                                  }
                                }).toList() ??
                                [],
                          ),
                          gap2,
                          Obx(() {
                            return ImageWrap(
                              images: _controller.selectedImages.value,
                              onDelete: (index) {
                                _controller.deleteSelectedImage(index);
                                setState(() {});
                              },
                            );
                          }),
                          CustomAttachmentWidget(
                            onSelect: (va) {
                              debugPrint("the image value$va");
                              _controller.addImages(va);
                              setState(() {});
                            },
                          ),
                          gap2,
                          NewInputCard(
                            label: "Enter your remarks here",
                            validatorMessage: "Please enter remarks",
                            controller: _controller.remarksController,
                            title: "Remarks ",
                            height: 90,
                            maxLines: 3,
                          ),
                          gap2,
                          AppButton(
                            text: "Mark As Complete",
                            backgroundColor: AppColors.secondaryThem,
                            onPressed: () {
                              _controller.gotoPreviewScreen();
                            },
                          )
                        ] else ...[
                          gap2,
                          CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                if (_controller.mainActivityReadModel.value
                                        .questionInputs?.isNotEmpty ==
                                    true)
                                  ..._controller.mainActivityReadModel.value
                                      .questionInputs!
                                      .map((input) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        rowTextsCommon(
                                            input.questionLabel?.labelName ??
                                                "",
                                            "",
                                            padding: EdgeInsets.zero),
                                        AppTexts.fw4fz4(
                                            input.activityInput ?? ""),
                                        gap1,
                                      ],
                                    );
                                  }),
                                if (_controller.viewActivity.value.attachments
                                        ?.isNotEmpty ==
                                    true)
                                  AttachmentViewWidget(
                                      imageList: _controller
                                              .viewActivity.value.attachments ??
                                          []),
                                gap2,
                                AppTexts.fw4fz4(
                                  "Remark",
                                ),
                                AppTexts.fw4fz4(
                                  _controller.viewActivity.value.remarks ?? "",
                                ),
                              ]),
                        ]
                      ],
                    ),
                  );
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }

  String formattedDate(String date) {
    if (date.isEmpty) return "";
    DateTime parsedDate = DateTime.parse(date);
    return DateFormat('dd/MM/yyyy').format(parsedDate);
  }
}
