import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/Se/feature/profile/controller/timetrack_controller.dart';


popupDialog() {
//   final _controller = Get.find<TimeTrackController>();
//   final _formKey = GlobalKey<FormState>();
//   final attendance = _controller.modelgetattendance.value;
//   final bool isPunchIn =
//       attendance?.punchIn == null || attendance!.punchIn!.isEmpty;

//   Get.dialog(
//     StatefulBuilder(
//       builder: (context, setState) {
//         return Dialog(
//           insetPadding: const EdgeInsets.all(20),
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxHeight: 700),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: SingleChildScrollView(
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       NewInputCard(
//                         title: "Remarks",
//                         label: "Enter your remarks",
//                         controller: _controller.RemarksController,
//                         validator: (v) =>
//                             v == null || v.isEmpty ? "Please enter remarks" : null,
//                       ),
//                       const SizedBox(height: 10),
//                       NewInputCard(
//                         title: isPunchIn
//                             ? "Starting Odometer"
//                             : "Ending Odometer",
//                         label: isPunchIn
//                             ? "Enter starting odometer"
//                             : "Enter ending odometer",
//                         controller: isPunchIn
//                             ? _controller.StartingodometerController
//                             : _controller.EndingOdometerController,
//                         validator: (v) =>
//                             v == null || v.isEmpty ? "Enter valid number" : null,
//                         formatter: true,
//                       ),
//                       const SizedBox(height: 10),
//                       Obx(() => _controller.selectedImage.isEmpty
//                           ? Container()
//                           : Wrap(
//                               spacing: 10,
//                               runSpacing: 10,
//                               children: List.generate(
//                                 _controller.selectedImage.length,
//                                 (index) => Stack(
//                                   children: [
//                                     Image.network(
//                                       _controller.selectedImage[index],
//                                       width: 80,
//                                       height: 80,
//                                       fit: BoxFit.cover,
//                                     ),
//                                     Positioned(
//                                       top: -5,
//                                       right: -5,
//                                       child: IconButton(
//                                         icon: const Icon(Icons.close,
//                                             color: Colors.red),
//                                         onPressed: () {
//                                           _controller.deleteSelectedImage(index);
//                                           setState(() {});
//                                         },
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             )),
//                       CustomAttachmentWidget(
//                         onSelect: (files) {
//                           _controller.addImages(files);
//                           setState(() {}); // refresh dialog after selecting images
//                         },
//                       ),
//                       const SizedBox(height: 20),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () => Get.back(),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: AppColors.white,
//                                 foregroundColor: AppColors.secondary,
//                               ),
//                               child: const Text("Cancel"),
//                             ),
//                           ),
//                           const SizedBox(width: 20),
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () async {
//                                 if (_formKey.currentState!.validate()) {
//                                   if (isPunchIn) {
//                                     await _controller.getpunchin();
//                                   } else {
//                                     await _controller.getpunchout();
//                                   }
//                                   // Clear fields and close dialog on success
//                                   _controller.RemarksController.clear();
//                                   _controller.selectedImage.clear();
//                                   if (context.mounted) Get.back();
//                                 }
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: AppColors.secondaryThem,
//                               ),
//                               child: const Text("Submit"),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     ),
//     barrierDismissible: false,
//     useSafeArea: true,
//   );
//}

// popup() {
  final _controller = Get.find<TimeTrackController>();
  final _formKey = GlobalKey<FormState>();

  final attendance = _controller.modelgetattendance.value;

  final bool isPunchIn =
      (attendance?.punchIn == null || attendance!.punchIn!.isEmpty);

  return showDialog(
    context: Get.context!,
    barrierDismissible: false,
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
                   textInputFormatter: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d*$')),
                      ],
                 
                  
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
