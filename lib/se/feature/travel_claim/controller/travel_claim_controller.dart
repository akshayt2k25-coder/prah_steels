import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_addclaim.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_travelmethod.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_sfgrid_travel_claim.dart';
import 'package:prabhusteels/Se/feature/travel_claim/controller/dayend_sfgrid_controller.dart';

class TravelclaimController extends GetxController {
  final Repository _repository = Repository();

  /// --- Reactive Variables ---
  final isLoadingDayend = false.obs;
  final isSubmitting = false.obs;

  final travelMethods = Rxn<Modeltravelmethod>();
  final selectedTravelMethod = Rxn<Method>();
  final selectedImages = <String>[].obs;
  final selectedFilter = "Today".obs;
  final modeltravelclaim = Rxn<ModelDayendSummary>();

  /// --- Controllers ---
  final fromDateController = TextEditingController();
  final toDateController = TextEditingController();
  final chargePerKmController = TextEditingController();
  final kmTraveledController = TextEditingController();
  final otherExpenseController = TextEditingController();
  final routeController = TextEditingController();
  final reasonController = TextEditingController();
  final totalAmountController = TextEditingController();

  DayendSfGrid? sfData;

  /// --- Form Key ---
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    _initializeDates();
    _addListeners();
    calculateTotalAmount();
    refreshAll();
  }

  @override
  void onClose() {
    fromDateController.dispose();
    toDateController.dispose();
    chargePerKmController.dispose();
    kmTraveledController.dispose();
    otherExpenseController.dispose();
    routeController.dispose();
    reasonController.dispose();
    totalAmountController.dispose();
    super.onClose();
  }

  /// --- Initialize Default Dates (1st day to today) ---
  void _initializeDates() {
    final now = DateTime.now();
    final firstDay = DateTime(now.year, now.month, 1);
    final format = DateFormat('dd/MM/yyyy');
    fromDateController.text = format.format(firstDay);
    toDateController.text = format.format(now);
  }

  /// --- Auto-calculate Total Amount ---
  void _addListeners() {
    chargePerKmController.addListener(calculateTotalAmount);
    kmTraveledController.addListener(calculateTotalAmount);
    otherExpenseController.addListener(calculateTotalAmount);
  }

  /// --- Refresh Everything (For Pull-To-Refresh or Default Load) ---
  Future<void> refreshAll() async {
    await Future.wait([
      _fetchTravelMethods(),
      fetchTravelClaimGrid(),
    ]);
  }

  /// --- Fetch Travel Methods ---
  Future<void> _fetchTravelMethods() async {
    try {
      final model = await _repository.travelMethod();
      travelMethods.value = model;
      kmTraveledController.text = model.totalKilometer.toString();
      chargePerKmController.text = "0";
      totalAmountController.text = "0";
    } catch (e) {
      debugPrint("Error fetching travel methods: $e");
    }
  }

  /// --- Fetch Travel Claim Grid Data ---
  Future<void> fetchTravelClaimGrid() async {
    try {
      isLoadingDayend.value = true;
      final response = await _repository.addentry_sfgrid(
        fromDate: fromDateController.text,
        toDate: toDateController.text,
      );
      modeltravelclaim.value = response;
      sfData = DayendSfGrid(dataitems: response.expenseData ?? []);
    } catch (e) {
      debugPrint("Error in dayend_sfgrid: $e");
    } finally {
      isLoadingDayend.value = false;
    }
  }

  /// --- Add / Remove Images ---
  void addImages(List<String> images) {
    selectedImages.value = images;
  }

  void deleteSelectedImage(int index) {
    selectedImages.removeAt(index);
  }

  /// --- Calculate Total ---
  void calculateTotalAmount() {
    final chargePerKm = double.tryParse(chargePerKmController.text) ?? 0.0;
    final kmTraveled = double.tryParse(kmTraveledController.text) ?? 0;
    final otherExpense = double.tryParse(otherExpenseController.text) ?? 0.0;
    final total = (chargePerKm * kmTraveled) + otherExpense;
    totalAmountController.text = total.toStringAsFixed(2);
  }

  /// --- Submit Travel Claim ---
  Future<void> submitForm() async {
    if (isSubmitting.value) return;
    isSubmitting.value = true;
    try {
      final totalamount = double.tryParse(totalAmountController.text) ?? 0.0;
      if (totalamount <= 0) {
        AppDialog.showSnackBar(
          ' Error',
          'Please enter total amount and it must be greater than 0.',
        );
        return;
      }
      final entry = TravelEntry(
        travelMethod: selectedTravelMethod.value?.name ?? '',
        kmTraveled:  int.tryParse(kmTraveledController.text) ?? 0,
        otherExpense: double.tryParse(otherExpenseController.text) ?? 0.0,
        remarks: reasonController.text,
        attachment: selectedImages,
        totalAmount:totalamount,
      );

      final response = await _repository.addentry(entry);
      debugPrint("Response: ${response.data1}, ${response.data2}");

      if (response.data1 == true) {
        Get.back();
        AppDialog.showSnackBar('Success', response.data2);
        await fetchTravelClaimGrid();
        _resetForm();
      } else {
        AppDialog.showSnackBar('Error', response.data2);
      }
    } catch (e) {
      AppDialog.showSnackBar('Error', e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  /// --- Reset Only Form Fields (Not Dates) ---
  void _resetForm() {
    chargePerKmController.text = "0";
    kmTraveledController.clear();
    otherExpenseController.text = "0";
    routeController.clear();
    reasonController.clear();
    totalAmountController.text = "0";
    selectedImages.clear();
    selectedTravelMethod.value = null;
  }
}
