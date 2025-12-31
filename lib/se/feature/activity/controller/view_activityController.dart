import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/activity/view/preview_activity_screen.dart';
import 'package:prabhusteels/Se/feature/activity/controller/actvitycontroller.dart';
import 'package:prabhusteels/Se/feature/activity/model/activity_read_model.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_screen_list.dart';

class ViewActivityController extends GetxController {
  final Repository _repository = Repository();

  /// Form & Reactive Variables
  final formKey = GlobalKey<FormState>();
  final viewActivity = ActivityReadModel().obs;
  final mainActivityReadModel = ActivityMaiModel().obs;
  final selectedImages = <String>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  /// Other States
  String selectedId = '';
  TextEditingController remarksController = TextEditingController();
  final Map<int, TextEditingController> textControllers = {};
  final RxMap<int, String?> selectedDropdownValues = <int, String?>{}.obs;
  List<QuestionInput> questionInputs = [];

  // 🟡 INITIALIZATION
  @override
  void onInit() {
    super.onInit();
    clearForm();
    _getArguments();
  }

  // 🧹 CLEAR FORM
  void clearForm() {
    remarksController.clear();
    textControllers.clear();
    selectedDropdownValues.clear();
    selectedImages.clear();
    questionInputs.clear();
  }

  // 🧾 GET ARGUMENTS (FROM PREVIOUS SCREEN)
  void _getArguments() {
    debugPrint("🔄 Retrieving navigation arguments...");
    if (Get.arguments != null && Get.arguments["id"] != null) {
      selectedId = Get.arguments["id"];
      debugPrint("📦 Received activity ID: $selectedId");
      getActivityRead(selectedId);
    } else {
      debugPrint("⚠️ No arguments received for ViewActivityController.");
    }
  }

  // 📥 FETCH ACTIVITY DETAILS
  Future<void> getActivityRead(String id) async {
    try {
      isLoading.value = true;
      debugPrint("📡 Fetching activity details for ID: $id");

      final response = await _repository.viewActivity(id);

      if (response == null) {
        errorMessage.value = "No activity found for ID $id";
        debugPrint("⚠️ Null response for ID: $id");
        return;
      }

      mainActivityReadModel.value = response;
      viewActivity.value = response.activity ?? ActivityReadModel();

      // Initialize dynamic input controllers
      final labels = viewActivity.value.activityType?.questionLabels ?? [];
      debugPrint("🧩 Found ${labels.length} question labels");

      for (var label in labels) {
        if (label.type == "text") {
          textControllers[label.id] = TextEditingController();
        } else if (label.type == "select") {
          selectedDropdownValues[label.id] = null;
        }
      }

      debugPrint("✅ Activity details successfully loaded.");
    } catch (e, stack) {
      errorMessage.value = e.toString();
      debugPrint("❌ Error loading activity details: $e");
      debugPrint(stack.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // 🔤 GET SPECIFIC TEXT CONTROLLER
  TextEditingController getTextController(int id) {
    return textControllers[id] ??= TextEditingController();
  }

  // 🖼️ IMAGE HANDLING
  void addImages(List<String> images) {
    selectedImages.assignAll(images);
    debugPrint("🖼️ Added ${images.length} images");
  }

  void deleteSelectedImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      debugPrint("🗑️ Removing image at index $index");
      selectedImages.removeAt(index);
    } else {
      debugPrint("⚠️ Invalid image index: $index");
    }
  }

  // 🧮 GENERATE QUESTION INPUTS
  List<QuestionInput> generateQuestionInputs() {
    final inputs = <QuestionInput>[];
    final labels = viewActivity.value.activityType?.questionLabels ?? [];

    for (var label in labels) {
      if (label.type == 'text') {
        final answer = textControllers[label.id]?.text ?? '';
        if (answer.isNotEmpty) {
          inputs.add(QuestionInput(
            activityQuestionLabelsId: label.id,
            activityInput: answer,
            question: label.labelName,
          ));
        }
      } else if (label.type == 'select') {
        final answer = selectedDropdownValues[label.id];
        if (answer != null && answer.isNotEmpty) {
          inputs.add(QuestionInput(
            activityQuestionLabelsId: label.id,
            activityInput: answer,
            question: label.labelName,
          ));
        }
      }
    }

    debugPrint("🧾 Generated ${inputs.length} question inputs");
    return inputs;
  }

  // 📋 FORM VALIDATION
  bool validateForm() {
    final isFormValid = formKey.currentState?.validate() ?? false;
    final labels = viewActivity.value.activityType?.questionLabels ?? [];

    bool areDropdownsValid = labels.every((label) {
      if (label.type == 'select') {
        final selected = selectedDropdownValues[label.id];
        return selected != null && selected.isNotEmpty;
      }
      return true;
    });

    if (!isFormValid || !areDropdownsValid) {
      AppDialog.showSnackBar("Validation", "Please fill all required fields.");
    }

    debugPrint(
        "✅ Form validation: $isFormValid, dropdowns valid: $areDropdownsValid");
    return isFormValid && areDropdownsValid;
  }

  // 👀 GO TO PREVIEW SCREEN
  void gotoPreviewScreen() {
    if (validateForm()) {
      questionInputs = generateQuestionInputs();
      Get.toNamed(PreviewActivityScreen.routeName, arguments: {
        "activity": viewActivity.value,
        "questions": questionInputs,
      });
      debugPrint(
          "➡️ Navigating to PreviewActivityScreen with ${questionInputs.length} inputs");
    }
  }

  // 🔁 UPDATE ACTIVITY
  Future<void> updateActivity() async {
    if (!validateForm()) return;

    try {
      isLoading.value = true;
      questionInputs = generateQuestionInputs();

      debugPrint(
          "📤 Updating activity (ID: $selectedId) with ${selectedImages.length} images");

      final response = await _repository.upDateActivity(
        id: selectedId,
        attachments: selectedImages.toList(),
        recordDetails: remarksController.text.trim(),
        questionInputs: questionInputs,
      );

      if (response.data1) {
        // Reset or reload main controller
        if (Get.isRegistered<ActivityController>()) {
          Get.find<ActivityController>().getActivityList();
        }

        AppDialog.showSnackBar('Success', response.data2);
        Get.offAllNamed(ActivityScreen.routeName);
        debugPrint("✅ Activity updated successfully.");
      } else {
        AppDialog.showSnackBar('Error', response.data2);
        debugPrint("⚠️ Activity update failed: ${response.data2}");
      }
    } catch (e, stack) {
      debugPrint("❌ Error updating activity: $e");
      debugPrint(stack.toString());
      AppDialog.showSnackBar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}

// class ViewActivitycontroller extends GetxController {
//   late final _repository = Repository();
//   final formKey = GlobalKey<FormState>();
//   String selecetdId = '';
//   var viewactivity = ActivityReadModel().obs;
//   var mainActivityReadModel = ActivityMaiModel().obs;
//   final selectedImage = <String>[].obs;
//   // List<Orderlist> OrderList = [];

//   TextEditingController detailedConroller = TextEditingController();
//   List<QuestionInput> questionInputs = [];
//   // For dynamic fields
//   final Map<int, TextEditingController> textControllers = {};
//   final RxMap<int, String?> selectedDropdownValues = <int, String?>{}.obs;

//   @override
//   void onInit() {
//     clear();
//     _getArguments();
//     super.onInit();
//   }

//   clear() {
//     detailedConroller.clear();
//   }

//   void _getArguments() {
//     print("calling");
//     if (Get.arguments != null) {
//       selecetdId = Get.arguments["id"];
//       getActivityRead(selecetdId);
//     }
//   }

//   void getActivityRead(String id) async {
//     try {
//       debugPrint("view activity id is $id");
//       var response = await _repository.viewActivity(id);
//       debugPrint(response.toString());
//       mainActivityReadModel.value = response;
//       viewactivity.value = response?.activity ?? ActivityReadModel();
//       final labels = viewactivity.value.activityType?.questionLabels ?? [];
//       for (var label in labels) {
//         if (label.type == "text") {
//           textControllers[label.id] = TextEditingController();
//         } else if (label.type == "select") {
//           selectedDropdownValues[label.id] = null;
//         }
//       }
//       debugPrint("view  activity ${viewactivity.toString()}");
//     } catch (e) {
//       debugPrint("the error is here $e");
//     } finally {}
//   }

//   TextEditingController getTextController(int id) {
//     return textControllers[id] ??= TextEditingController();
//   }

//   addImages(va) {
//     selectedImage.value = va;
//   }

//   deleteSelectedImage(int index) {
//     selectedImage.value.removeAt(index);
//   }

//   List<QuestionInput> generateQuestionInputs() {
//     List<QuestionInput> questionInputs = [];

//     // Iterate through each label in your view model to gather inputs
//     for (QuestionLabel label
//         in viewactivity.value.activityType?.questionLabels ?? []) {
//       if (label.type == 'text') {
//         // For 'text' input, get the value from TextEditingController
//         String? answer = textControllers[label.id]?.text;
//         if (answer != null && answer.isNotEmpty) {
//           questionInputs.add(QuestionInput(
//               activityQuestionLabelsId: label.id,
//               activityInput: answer,
//               question: label.labelName));
//         }
//       } else if (label.type == 'select') {
//         // For 'select' input, get selected value from selectedDropdownValues
//         String? answer = selectedDropdownValues[label.id];
//         if (answer != null && answer.isNotEmpty) {
//           questionInputs.add(QuestionInput(
//               activityQuestionLabelsId: label.id,
//               activityInput: answer,
//               question: label.labelName));
//         }
//       }
//     }

//     return questionInputs;
//   }

//   void gotoPrevieScreen() {
//     if (validateForm()) {
//       questionInputs = generateQuestionInputs();
//       Get.toNamed(PreviewActivityScreen.routeName);
//     }
//   }

//   bool validateForm() {
//     final isFormValid = formKey.currentState?.validate() ?? false;

//     // Manually check dropdowns
//     bool areDropdownsValid = true;
//     final labels = viewactivity.value.activityType?.questionLabels ?? [];

//     for (var label in labels) {
//       if (label.type == 'select') {
//         final selected = selectedDropdownValues[label.id];
//         if (selected == null || selected.isEmpty) {
//           areDropdownsValid = false;
//           break;
//         }
//       }
//     }

//     return isFormValid && areDropdownsValid;
//   }

//   Future<void> upDateActivity() async {
//     if (formKey.currentState?.validate() == true) {
//       try {
//         final response = await _repository.upDateActivity(
//             id: selecetdId,
//             attachments: selectedImage.value,
//             recordDetails: detailedConroller.text,
//             questionInputs: questionInputs);
//         if (response.data1) {
//           if (Get.isRegistered<ActivityController>()) {
//             Get.delete<ActivityController>(); // Remove old instance
//           }
//           Get.toNamed(ActivityScren.routeName);
//           AppDialog.showSnackBar('Success', response.data2);
//         } else {
//           AppDialog.showSnackBar('Error', response.data2);
//         }
//       } catch (e) {
//         debugPrint(e.toString());
//         AppDialog.showSnackBar('Error', e.toString());
//       }
//     }
//   }
// }
