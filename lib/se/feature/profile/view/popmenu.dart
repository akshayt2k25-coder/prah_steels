import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/Se/feature/profile/controller/timetrack_controller.dart';

popup() {
  final _controller = Get.find<TimeTrackController>();
  final _formKey = GlobalKey<FormState>();

  final attendance = _controller.modelgetattendance.value;

  /// ✅ Logic correction:
  /// Show "Starting Odometer Reading" when:
  /// - punchIn is empty (first time)
  /// Show "Ending Odometer Reading" when:
  /// - punchIn exists but punchOut is empty
  final bool isPunchIn =
      (attendance?.punchIn == null || attendance!.punchIn!.isEmpty);

  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (context) => AlertDialog(
      contentPadding: const EdgeInsets.all(20),
      content: Form(
        key: _formKey,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 380,
            // max height allows grow with attachments
            maxHeight: 700,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NewInputCard(
                  title: "Remarks",
                  label: "Enter your remarks",
                  showValidator: true,
                  validatorMessage: "Please enter your remarks",
                  controller: _controller.RemarksController,
                ),
                const SizedBox(height: 10),
                NewInputCard(
                  title: isPunchIn
                      ? "Starting Odometer Reading"
                      : "Ending Odometer Reading",
                  label: isPunchIn
                      ? "Enter starting odometer"
                      : "Enter ending odometer",
                  showValidator: true,
                  formatter: true,
                  validatorMessage: "This field is required",
                  controller: isPunchIn
                      ? _controller.StartingodometerController
                      : _controller.EndingOdometerController,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter valid number" : null,
                ),
                const SizedBox(height: 10),
                Obx(() => ImageWrap(
                      images: _controller.selectedImage.value,
                      onDelete: (i) => _controller.deleteSelectedImage(i),
                    )),
                CustomAttachmentWidget(
                  onSelect: (files) => _controller.addImages(files),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Get.back(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.white,
                          foregroundColor: AppColors.secondary,
                        ),
                        child: const Text("Cancel"),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            if (isPunchIn) {
                              _controller.getpunchin();
                            } else {
                              _controller.getpunchout();
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryThem,
                        ),
                        child: const Text("Submit"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
