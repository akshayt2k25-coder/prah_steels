import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/Se/feature/profile/controller/timetrack_controller.dart';

Applyleave_popup() {
  late final _controller = Get.put(TimeTrackController());
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.all(20),
        content: Container(
          width: 380,
          height: 310,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Apply Leave for Today",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              gap2,
              NewInputCard(
                title: "Remarks",
                height: 80,
                label: "Enter your remarks ",
                showValidator: true,
                validatorMessage: "Please Enter your remarks",
                controller: _controller.ApplyleaveRemarksController,
                validator: (value) {
                  return null;
                },
              ),
              gap2,
              Obx(() => CustomDropDownWidget<String>(
                    title: "Leave Type ",
                    suffixIconData: Icons.keyboard_arrow_down,
                    getItemTAble: (value) => value,
                    hintText: "Full Day",
                    onSuffixIcon: () {},
                    itemList: _controller.leaveTypes,
                    selectedItem: _controller.Selectedleavetype.value ?? "",
                    onChanged: (value) {
                      _controller.Selectedleavetype.value = value;
                    },
                  )),
              gap2,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        _controller.ApplyleaveRemarksController.clear();
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(color: AppColors.secondary),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 30.0),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _controller.applyleave();
                      },
                      child: Text("Submit"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondaryThem,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        )),
  );
}
