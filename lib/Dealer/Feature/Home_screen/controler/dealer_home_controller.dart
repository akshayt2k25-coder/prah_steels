import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/target_model.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/pdf_ledger.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/model_support.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/model_ledger.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/se_routes/model/model_todayrouteschedule.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/view/excelexport_ledger.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/monthly_transaction_model.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_request.dart';

class DealerHomemaincontroller extends GetxController {
  /// -------------------- Variables --------------------
  RxString selectedMonth = 'January'.obs;
  RxString selectedYear = '2025'.obs;
var isLoading=false.obs;
  RxString selectedMonth_target = 'January'.obs;
  RxString selectedYear_target = '2025'.obs;
  RxString userName = ''.obs;
  RxString currentPlace = ''.obs;
  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;
  final _repository = DealerRepository();

  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  final modelLedger = ModelLedger().obs;
  final modelSupport = ModelSupport().obs;
  final todayTrip = Rxn<Modeltodayrouteschedule>();
  final dataModelMonthTransactionSummary = MonthlyTransactionModel().obs;
  final dataModelTarget = ModelTarget().obs;
  final RxList<ModelAsodealerorderlist> orderList =
      <ModelAsodealerorderlist>[].obs;
  final RxList<Modeldealercreatenote> outstandingPaymentList =
      <Modeldealercreatenote>[].obs;

  // Optional loading flag
  // final RxBool isLoading = false.obs;

  /// -------------------- Lifecycle --------------------
  @override
  Future<void> onInit() async {
    super.onInit();
    debugPrint("🚀 DealerHomeMainController initialized.");

    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);

    fromDateController.text = DateFormat('dd/MM/yyyy').format(firstDayOfMonth);
    toDateController.text = DateFormat('dd/MM/yyyy').format(now);

    updateDate();
    getProducts();

    await getCurrentLocation();
    await getDealerOrderRequestList();
    await getMonthlyTransactionReport();
    await getTargetReport();
    
 

    await getLedger();
    await getSupport();

    debugPrint("✅ DealerHomeMainController setup complete.");
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        getDealerCreditNotes( selectedProduct.value.productId.toString());
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  selectProductType(ProductModel value) {
    selectedProduct.value = value;
     getDealerCreditNotes( selectedProduct.value.productId.toString());
  }

  /// -------------------- Month / Year Selectors --------------------
  void selectMonthFunc(String month) {
    selectedMonth.value = month;
    debugPrint("📅 Month selected: $month");
    getMonthlyTransactionReport();
  }

  void selectYearFunc(String year) {
    selectedYear.value = year;
    debugPrint("📆 Year selected: $year");
    getMonthlyTransactionReport();
  }

  /// -------------------- Month / Year Selectors --------------------
  void selectMonthTagetFunc(String month) {
    selectedMonth_target.value = month;
    debugPrint("📅 Month selected: $month");
    getTargetReport();
  }

  void selectYearTargetFunc(String year) {
    selectedYear_target.value = year;
    debugPrint("📆 Year selected: $year");
    getTargetReport();
  }

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
    debugPrint(
        "🕒 Date updated to ${selectedMonth.value} ${selectedYear.value}");
  }

  String getMonthNumber(String monthName) {
    final monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return (monthNames.indexOf(monthName) + 1).toString();
  }

  Future<void> getSupport() async {
    debugPrint("🔄 Fetching support data...");
    try {
      final response = await _repository.getSupport();
      modelSupport.value = response;
      debugPrint("✅ Support data fetched successfully.");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching support data: $e");
      debugPrint("Stack trace: $stackTrace");
    } finally {
      debugPrint("➡️ getSupport() completed.");
    }
  }

  /// -------------------- Location --------------------
  Future<void> getCurrentLocation() async {
    debugPrint("📍 Getting current location...");

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        debugPrint("⚠️ Location services are disabled. Opening settings...");
        await Geolocator.openLocationSettings();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.deniedForever) {
          debugPrint("🚫 Location permissions permanently denied.");
          return;
        }
      }

      final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      debugPrint(
          "📌 Position: Lat=${position.latitude}, Lng=${position.longitude}");

      final placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        currentPlace.value =
            "${place.locality}, ${place.administrativeArea}, ${place.country}";
        debugPrint("🏙️ Current place: ${currentPlace.value}");
      }
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching location: $e");
      debugPrint("Stack trace: $stackTrace");
    } finally {
      debugPrint("➡️ getCurrentLocation() completed.");
    }
  }

  /// -------------------- API Calls --------------------
  Future<void> getMonthlyTransactionReport() async {
    debugPrint(
        "🔄 Fetching monthly transaction report for ${selectedMonth.value} ${selectedYear.value}...");
    try {
      final monthCount = getMonthNumber(selectedMonth.value);
      final response = await _repository.getMonthlyTransactionReport(
        month: monthCount,
        year: selectedYear.value,
        productId: selectedProduct.value.productId.toString()

      );
      dataModelMonthTransactionSummary.value = response;
      debugPrint("✅ Monthly transaction report fetched successfully.");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching monthly transaction report: $e");
      debugPrint("Stack trace: $stackTrace");
    } finally {
      debugPrint("➡️ getMonthlyTransactionReport() completed.");
    }
  }

  Future<void> getTargetReport() async {
    debugPrint(
        "🔄 Fetching target report for ${selectedMonth_target.value} ${selectedYear_target.value}...");
    try {
      final monthCount = getMonthNumber(selectedMonth_target.value);
      final response = await _repository.getTargetReport(
        month: monthCount,
        year: selectedYear_target.value,
        productId: selectedProduct.value.productId.toString()
      );
      dataModelTarget.value = response;
      debugPrint("✅ target report fetched successfully.");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching target report: $e");
      debugPrint("Stack trace: $stackTrace");
    } finally {
      debugPrint("➡️ getTargetReport() completed.");
    }
  }

  Future<void> getDealerCreditNotes(String productId) async {
    debugPrint("🔄 Fetching dealer credit notes...");
    try {
      isLoading(true);
      final response = await _repository.getCreditNotes(productId);
      outstandingPaymentList.value = response;
      debugPrint(
          "✅ Credit notes fetched successfully. Total: ${outstandingPaymentList.length}");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching credit notes: $e");
      debugPrint("Stack trace: $stackTrace");
    } finally {
      isLoading(false);
      debugPrint("➡️ getDealerCreditNotes() completed.");
    }
  }

  Future<void> getDealerOrderRequestList() async {
    debugPrint("🔄 Fetching dealer order list...");
    try {
      final response = await _repository.getDealerOrderRequestList(selectedProduct.value.productId.toString());
      orderList.value = response;
      debugPrint(
          "✅ Dealer order list fetched successfully. Total: ${orderList.length}");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching dealer order list: $e");
      debugPrint("Stack trace: $stackTrace");
    } finally {
      debugPrint("➡️ getDealerOrderList() completed.");
    }
  }

  Future<void> getLedger() async {
    debugPrint(
        "🔄 Fetching ledger from ${fromDateController.text} to ${toDateController.text}...");
    try {
      final response = await _repository.getLedger(
          fromDate: fromDateController.text,
          toDate: toDateController.text,
          productCode: selectedProduct.value.productId.toString() ?? "");
      modelLedger.value = response;
      debugPrint(
          "✅ Ledger fetched successfully. Entries: ${modelLedger.value.ledger?.length ?? 0}");
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching ledger: $e");
      debugPrint("Stack trace: $stackTrace");
    } finally {
      debugPrint("➡️ getLedger() completed.");
    }
  }

  /// -------------------- Export Functions --------------------
  Future<void> exportDataGridToExcel() async {
    debugPrint("📤 Exporting ledger data to Excel...");

    if (modelLedger.value.ledger == null || modelLedger.value.ledger!.isEmpty) {
      debugPrint("⚠️ No ledger data available for export.");
      Get.snackbar("No Data", "No ledger data to export.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    try {
      await Excelexport_Ledger()
          .EXCELEXPORT_LEADGER_REPORTS(modeldata: [modelLedger.value]);
      debugPrint("✅ Excel export completed successfully.");
      Get.snackbar("Success", "Exported successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e, stackTrace) {
      debugPrint("❌ Excel export failed: $e");
      debugPrint("Stack trace: $stackTrace");
      Get.snackbar("Export Failed", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      debugPrint("➡️ exportDataGridToExcel() completed.");
    }
  }

  Future<void> exportDataGridToPdf() async {
    debugPrint("📄 Exporting ledger data to PDF...");

    if (modelLedger.value.ledger == null || modelLedger.value.ledger!.isEmpty) {
      debugPrint("⚠️ No ledger data available for PDF export.");
      Get.snackbar("No Data", "No ledger data to export.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    try {
      await PdfExportLedger()
          .PDFEXPORT_LEDGERS_REPORT(modeldata: [modelLedger.value]);
      debugPrint("✅ PDF export completed successfully.");
      Get.snackbar("Success", "Exported successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e, stackTrace) {
      debugPrint("❌ PDF export failed: $e");
      debugPrint("Stack trace: $stackTrace");
      Get.snackbar("Pdf Failed", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      debugPrint("➡️ exportDataGridToPdf() completed.");
    }
  }
}