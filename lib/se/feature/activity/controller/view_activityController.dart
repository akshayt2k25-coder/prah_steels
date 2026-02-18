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

  final formKey = GlobalKey<FormState>();
  final viewActivity = ActivityReadModel().obs;
  final mainActivityReadModel = ActivityMaiModel().obs;
  final selectedImages = <String>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  String selectedId = '';
  TextEditingController remarksController = TextEditingController();
  final Map<int, TextEditingController> textControllers = {};
  final RxMap<int, String?> selectedDropdownValues = <int, String?>{}.obs;
  List<QuestionInput> questionInputs = [];

  @override
  void onInit() {
    super.onInit();
    clearForm();
    _getArguments();
  }

  void clearForm() {
    remarksController.clear();
    textControllers.clear();
    selectedDropdownValues.clear();
    selectedImages.clear();
    questionInputs.clear();
  }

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

  Future<void> getActivityRead(String id) async {
    try {
      isLoading.value = true;
      debugPrint("📡 Fetching activity details for ID: $id");

      final response = await _repository.viewActivity(id);

      mainActivityReadModel.value = response;
      viewActivity.value = response.activity ?? ActivityReadModel();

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

  TextEditingController getTextController(int id) {
    return textControllers[id] ??= TextEditingController();
  }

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
        if (Get.isRegistered<ActivityController>()) {
          Get.find<ActivityController>().getActivityList("");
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
