import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/basic_infomation.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_detailed_controller.dart';

class OpenLeadDetailedScreen extends StatelessWidget {
  OpenLeadDetailedScreen({super.key});
  static const routeName = "/leadsOpenedDetailedScreen";

  final _formKey = GlobalKey<FormState>();
  final _typeOfVisitKey = GlobalKey();
  final _constructionTypeKey = GlobalKey();
  final _stageOfConstructionKey = GlobalKey();
  final _leadScoreKey = GlobalKey();
  final _leadSourceKey = GlobalKey();
  final OpenLeadDeatiledController _controller = Get.find();

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => CusttomCommonAppBAr(
                  appBArName: _controller.customerName.value,
                )),
            Expanded(child: _buildBody())
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      controller: _controller.scrollController,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacings.marginWidth,
        vertical: AppSpacings.marginHeight,
      ),
      child: Form(
        key: _formKey,
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStatusSection(),
              _buildNavigationButton(),
              _buildVolumeSummary(),
              _followupHeader(),
              _buildVisitDropdowns(),
              _buildSourceSection(),
              _buildDealVolumeField(),
              _buildPreviousFollowups(),
              _buildStatusUpdateSection(),
              _buildSubmitButton(),
            ],
          );
        }),
      ),
    );
  }

  /// ✅ Status, Header & Navigation
  Widget _buildStatusSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        rowTextsCommon("Status", "Date",
            padding: EdgeInsets.only(bottom: 10.h)),
        rowTextsCommon(
          "Open",
          _controller.createdate.value,
          leftTextStyle: _valueTextStyle(),
          rightTextStyle: _valueTextStyle(),
        ),
        gap2
      ],
    );
  }

  Widget _buildNavigationButton() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: BorderedTextArrowButton(
                color: AppColors.lightred,
                heading: "Basic information",
                onTAp: () {
                  Get.toNamed(
                    BasicInfomationScreen.routeName,
                    arguments: {
                      "id": _controller.selectedId,
                    },
                  );
                },
              ),
            ),
          ],
        ),
        gap2,
        Divider(color: AppColors.black, thickness: .5),
        gap2
      ],
    );
  }

  /// ✅ Deal Volume Section
  Widget _buildVolumeSummary() {
    if (_controller.selectedLeadStatus.value?.toLowerCase() == "opened" ||
        (_controller.totaldealvolume ?? 0) <= 0) {
      return const SizedBox.shrink();
    }
    final double currentDealVolume =
        double.tryParse(_controller.currentDealVolume.text) ?? 0;
    return Column(
      children: [
        CommonCurvedContentContainer(
          backgroundColor: AppColors.primary,
          children: [
            rowTextsCommon(
              "Total Deal Volume",
              "${AppFormatter.formatNumberFromStringtoDoblewithComas(
                "${_controller.totaldealvolume.toString()}",
              )} Ton",
              rightTextStyle: _valueTextStyle(),
            ),
            _buildVolumeRow(
              "Won Volume",
              _controller.wonvolume?.toDouble(),
            ),
            _buildVolumeRow(
              "Lost Volume",
              _controller.lostvolume?.toDouble(),
            ),
            if (currentDealVolume > 0)
              rowTextsCommon(
                "Current Deal Volume",
                "${AppFormatter.formatNumberFromStringtoDoblewithComas(
                  _controller.currentDealVolume.text,
                )} Ton",
                rightTextStyle: _valueTextStyle(),
                padding: EdgeInsets.zero,
              ),
          ],
        ),
        gap2,
      ],
    );
  }

  /// ✅ Follow-up Information title
  Widget _followupHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTexts.Subheading("Follow-Up Information"),
        gap1,
        greyContentText("Update form fields to follow up on this lead."),
        gap2
      ],
    );
  }

  /// ✅ Dropdown fields Section
  Widget _buildVisitDropdowns() {
    return Obx(() {
      return Column(
        children: [
          CustomDropDownWidget(
            key: _typeOfVisitKey,
            title: "Type of visit",
            hintText: "Select type of visit",
            selectedItem: _controller.selectedTypeOfVisit.value,
            itemList: _controller.typeOfVisitList.value,
            onChanged: _controller.selectTypeOfVisit,
            isValidator: true,
            getItemTAble: (ak) => ak,
          ),
          gap2,
          CustomDropDownWidget(
            key: _constructionTypeKey,
            title: "Construction Type",
            hintText: "Select construction type",
            selectedItem: _controller.selectedConstructionType.value,
            itemList: _controller.constructionTypeList.value,
            onChanged: _controller.selectConstructionType,
            isValidator: true,
            getItemTAble: (ak) => ak,
          ),
          Obx(() {
            if (_controller.selectedConstructionType.value?.toLowerCase() ==
                "other (specify)") {
              debugPrint(
                  "Selected Construction Type: ${_controller.selectedConstructionType.value}");
              return Column(
                children: [
                  gap2,
                  NewInputCard(
                    title: "Other Name",
                    controller: _controller.constructionTypeOtherController,
                    validatorMessage: "Enter other name",
                    height: 70,
                    showValidator: true,
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          }),
          gap2,
          CustomDropDownWidget(
            key: _stageOfConstructionKey,
            title: "Stage of Construction",
            hintText: "Select stage of construction",
            selectedItem: _controller.selectedStageOfConstruction.value,
            itemList: _controller.stageOfConstructionList.value,
            onChanged: _controller.selectStageOfConstruction,
            isValidator: true,
            getItemTAble: (ak) => ak,
          ),
          gap2,
          CustomDropDownWidget(
            key: _leadScoreKey,
            title: "Lead Score",
            hintText: "Select lead score",
            selectedItem: _controller.selectedLeadScore.value,
            itemList: _controller.leadScoreList.value,
            onChanged: _controller.selectLeadScore,
            isValidator: true,
            getItemTAble: (ak) => ak,
          ),
          gap2,
          CustomDropDownWidget(
            key: _leadSourceKey,
            title: "Lead Source",
            hintText: "Select lead source",
            selectedItem: _controller.selectedLeadSource.value,
            itemList: _controller.leadSourcesList.value,
            onChanged: _controller.selectLeadSource,
            isValidator: true,
            getItemTAble: (ak) => ak,
          ),
          gap2
        ],
      );
    });
  }

  Widget _buildSourceSection() {
    return Obx(() {
      final source = _controller.selectedLeadSource.value?.toLowerCase();

      if (source == "dealer") {
        return Column(
          children: [
            DealersSector(
              title: "Dealer Name",
              maxSelection: 1,
              controller: _controller.dealerController,
              onChanged: (list) {
                if (list.isNotEmpty) _controller.dealerSelection(list.first);
              },
              items: _controller.dealerList,
            ),
            gap2,
          ],
        );
      }

      if (source != null && source != "own") {
        return Column(
          children: [
            NewInputCard(
              title: "Source Name",
              label: "Select lead source",
              showValidator: true,
              controller: _controller.sourceNameController,
              validatorMessage: "Enter source name",
              height: 80,
            ),
            gap2,
          ],
        );
      }
      return const SizedBox.shrink();
    });
  }

  Widget _buildDealVolumeField() {
    final value = _controller.currentDealVolume.text;
    return Column(
      children: [
        NewInputCard(
          title: "Total Deal Volume ",
          label: "Volume in Ton",
          controller: _controller.currentDealVolume,
          readOnly: value.isNotEmpty && value != "0",
          showValidator: true,
          validatorMessage: "Please enter deal volume",
          formatter: true,
          textInputFormatter: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
          ],
        ),
        gap2
      ],
    );
  }

  Widget _buildPreviousFollowups() {
    final followUps = _controller.viewLead.value.followUps;
    if (followUps == null || followUps.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        greyContentText("Previous follow-up & reason are shown below."),
        Column(
          children: followUps.map((f) {
            return Column(
              children: [
                gap2,
                CommonCurvedContentContainer(
                  backgroundColor: AppColors.primary,
                  children: [
                    rowTextsCommon(
                      "Date",
                      AppFormatter.convertDate(f.followUpDate.toString(), 2026),
                      rightTextStyle: _valueTextStyle(),
                    ),
                    rowTextsCommon(
                      "Reason",
                      f.followUpReason ?? "",
                      rightTextStyle: _valueTextStyle(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStatusUpdateSection() {
    return Obx(() {
      final bool isFollowUp =
          _controller.selectedLeadStatus.value?.toLowerCase() == "follow up";

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gap1,
          greyContentText("Update Status of this lead."),
          gap2,
          CustomDropDownWidget(
            title: "Status",
            hintText: "Select status",
            selectedItem: _controller.selectedLeadStatus.value,
            itemList: _controller.leadStatusList.value,
            onChanged: (v) => _controller.selectLeadStatus(v),
            isValidator: true,
            getItemTAble: (ak) => ak,
          ),
          gap2,
          if (isFollowUp) ...[
            PopUpDateFormField(
              format: DateFormat('dd/MM/yyyy'),
              controller: _controller.followUpDateController,
              label: "New follow-up date",
              enable: true,
            ),
            gap2,
            NewInputCard(
              title: "Reason for change",
              controller: _controller.reasonForChangeController,
              validatorMessage: "Enter reason",
              height: 80,
              showValidator: true,
              maxLines: 1,
            ),
            gap2
          ]
        ],
      );
    });
  }

  /// ✅ Submit Button
  Widget _buildSubmitButton() {
    return AppButton(
      text: _controller.selectedLeadStatus.value?.toLowerCase() == "follow up"
          ? "Submit"
          : "Continue",
      backgroundColor: AppColors.secondaryThem,
      onPressed: _onContinuePressed,
    );
  }

  void _onContinuePressed() {
    if (_controller.selectedTypeOfVisit.value == null) {
      _scrollTo(_typeOfVisitKey);
      Get.snackbar("Required", "Please select Type of Visit");
      return;
    }

    if (_controller.selectedConstructionType.value == null) {
      _scrollTo(_constructionTypeKey);
      Get.snackbar("Required", "Please select Construction Type");
      return;
    }

    if (_controller.selectedStageOfConstruction.value == null) {
      _scrollTo(_stageOfConstructionKey);
      Get.snackbar("Required", "Please select Stage of Construction");
      return;
    }

    if (_controller.selectedLeadScore.value == null) {
      _scrollTo(_leadScoreKey);
      Get.snackbar("Required", "Please select Lead Score");
      return;
    }

    if (_controller.selectedLeadSource.value == null) {
      _scrollTo(_leadSourceKey);
      Get.snackbar("Required", "Please select Lead Source");
      return;
    }

    if (_formKey.currentState?.validate() != true) return;

    _controller.continuePress(); // ✅ business logic only
  }
}

/// ✅ Styles
TextStyle _valueTextStyle() => GoogleFonts.poppins(
      color: AppColors.secondary.withOpacity(.7),
      fontSize: 12.sp,
      fontWeight: FontWeight.w600,
    );

/// ✅ Helper
Widget _buildVolumeRow(String title, double? volume) {
  if ((volume ?? 0) <= 0) return const SizedBox.shrink();
  return rowTextsCommon(
    title,
    "${volume!.toStringAsFixed(2)} Ton",
    rightTextStyle: GoogleFonts.poppins(
      fontSize: 12.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.secondary,
    ),
  );
}
