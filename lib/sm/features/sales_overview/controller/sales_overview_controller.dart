import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Sm/repositorysm.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Dealer/repositorydealer.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_region.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_target.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalsalesquantity.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalstockinsight.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalcreditnote.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_customerperformance.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_filterleadsummary.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalsalesperformance.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_dealervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_influencervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_target_ashiyanaa.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_target_influencervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_target_product.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_target_uniqueleads.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_totalcreditnotes.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_outstandingpaymentcollection.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/stock_insight_sfgrid_controller.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/sales_performance_sfgrid_controller.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_highestandlowest_sellingproduct.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_salesperformance.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_totalleadgenerated.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_totalsalesquantity.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetuniqueleads.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalcreditnotes.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetproduct.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_dealervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_influencervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_totaloutstandingpayment.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetashiyana.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalleadgenerated.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalsalesquantity.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totaloutstandingpayment.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetinfluencervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/excel_export/excelexport_totalcollectionagainst_outstandingpayment.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalcollectionaganistoutstandingpayment.dart';

class SalesOverviewController extends GetxController {
  late final _repository = SmRepository();
  final RxString selectedMonth = DateFormat('MMMM').format(DateTime.now()).obs;
  final RxString selectedYear = DateTime.now().year.toString().obs;
  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;
  RxList<EmployeeType> employeeList = <EmployeeType>[
    EmployeeType(id: 1, name: "SE"),
    EmployeeType(id: 2, name: "ASO"),
    EmployeeType(id: 3, name: "DSM"),
    EmployeeType(id: 4, name: "RSM")
  ].obs;
  var selecedEmployeeType = Rxn<EmployeeType>();
  var seleced_Employeetype = Rxn<EmployeeType>();
  var isLoading = false.obs;

  //RxString selected_employeetype = "SE".obs;

  RxList<ModelCustomerType> customerTypeList = <ModelCustomerType>[].obs;
  var customerType = Rxn<ModelCustomerType>(
      ModelCustomerType(customerTypeId: 1, customerTypeName: "ACE"));

  RxString selectedMonth_salesandleadsummary =
      DateFormat('MMMM').format(DateTime.now()).obs;
  RxString selectedYear_salesandleadsummary =
      DateTime.now().year.toString().obs;

  RxString selectedMonth_target = DateFormat('MMMM').format(DateTime.now()).obs;
  RxString selectedYear_target = DateTime.now().year.toString().obs;

  RxString selectedMonth_dealerandinfluencer =
      DateFormat('MMMM').format(DateTime.now()).obs;
  RxString selectedYear_dealerandinfluencer =
      DateTime.now().year.toString().obs;

  RxString selectedMonth_totalcreditnote =
      DateFormat('MMMM').format(DateTime.now()).obs;
  RxString selectedYear_totalcreditnote = DateTime.now().year.toString().obs;

  RxString selectedMonth_totalsalesperformance =
      DateFormat('MMMM').format(DateTime.now()).obs;
  RxString selectedYear_totalsalesperformance =
      DateTime.now().year.toString().obs;

  RxString selectedMonth_highestandlowestsellingproduct =
      DateFormat('MMMM').format(DateTime.now()).obs;
  RxString selectedYear_highestandlowestsellingproduct =
      DateTime.now().year.toString().obs;

  RxString selectedMonth_customerperfomance =
      DateFormat('MMMM').format(DateTime.now()).obs;
  RxString selectedYear_customerperformance =
      DateTime.now().year.toString().obs;

  RxBool isloading_stockinsight = true.obs;
  RxBool isloading_salesperfomance = true.obs;

  var ModelSalesoverview_salesandleadsummary =
      ModelsalesoverviewSalesandleadsummary().obs;

  var ModelSalesoverview_filtersalesandleadsummary =
      ModelsalesoverviewFiltersalesandleadsummary().obs;

  var ModelExcelexport_totalsalesquantity =
      <ModelExcelexportTotalsalesquantity>[].obs;

  var ModelExcelexport_totalleadgenerated =
      <ModelExcelexportTotalleadgenerated>[].obs;

  var ModelExcelexport_totaloutstandingpayment =
      <ModelExcelexportTotalOutstandingPayment>[].obs;

  var ModelExcelexport_totalcollectionagainst_outstandingpayment =
      <ModelExcelexportTotalCollectionAgainstOutstandingPayments>[].obs;

  var ModelExcelexport_targetacheivement_uniqueleads =
      <ModelExcelexportTargetUniqueLeads>[].obs;

  var ModelExcelexport_targetacheivement_influencervisit =
      <ModelExcelexportTargetInfluencervisit>[].obs;

  var ModelExcelexport_targetacheivement_ashiyanaa =
      <ModelExcelexportTargetAshiyanaa>[].obs;

  var ModelExcelexport_targetacheivement_product =
      <ModelExcelexportTargetProducts>[].obs;

  var ModelExcelexport_influencervisit =
      <ModelExcelexportInfluencervisit>[].obs;

  var ModelExcelexport_dealervisit = <ModelExcelexportDealervisit>[].obs;

  var ModelExcelexport_totalcreditnotes =
      <ModelExcelexportTotalCreditNotes>[].obs;

  var ModelSalesoverview_outstandingpaymentcollection =
      ModelsalesoverviewOutstandingpaymentcollection().obs;

  var ModelSalesoverview_target = ModelsalesoverviewTarget().obs;
  var ModelSalesoverview_totalstockinsight =
      <ModelsalesoverviewTotalstockinsight>[].obs;
  var ModelSalesoverview_totalcreditnotes =
      ModelsalesoverviewTotalcreditnote().obs;

  var leadType = "All".obs;
  final leadTypes = ["All", "Open", "Won", "Lost"];

  var selected_region = Rxn<ModelsalesoverviewRegion>();
  var ModelSalesoverview_region_list = <ModelsalesoverviewRegion>[].obs;
  var ModelSalesoverview_totalsalesperformance =
      <ModelsalesoverviewTotalsalesperfomace>[].obs;

  var ModelSalesoverview_highestandlowestsellingproduct =
      ModelsalesoverviewHighestandlowestsellingitems().obs;

  var ModelSalesoverview_customerperformance =
      ModelsalesoverviewCustomerperformance().obs;

  //model rxlist ayitte declare chayethe kodukunne
  SalesPerformanceSfGrid? sfdata_salesperformance;
  StockInsightSfGrid? sfdata;
  late ScrollController scrollController;

  @override
  void onInit() {
    scrollController = ScrollController();
    getProducts();
    getCustomerType();
    super.onInit();
  }

  refreshApiCalling() async {
    updateDate();
    Salesoverview_salesandleadsummary();
    Salesoverview_fiter_saleandleadsummary();
    Salesoverview_outstanding();
    Salesoverview_gettotalstockinsight();
    Salesoverview_totalcreditnote();
    Salesoverview_getregion();
    Salesoverview_totalsalesperformance();
    Salesoverview_Highestandlowest_sellingproduct();
    Salesoverview_customerperformance();
    Excelexport_totalsalesquantity();
    Excelexport_totalleadgenerated();
    Excelexport_totaloutstandingpayment();
    Excelexport_TotalCollectionAgainstOutstandingPayment();
    Excelexport_TargetandAcheivement_Uniqueleads();
    Excelexport_TargetandAcheivement_InfluencerVisit();
    Excelexport_TargetandAcheivement_Ashiyanaa();
    Excelexport_TargetandAcheivement_Product();
    Excelexport_DealerVist();
    Excelexport_InfluencerVisit();
    Excelexport_TotalCreditNotes();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      isLoading(true);
      final response = await DealerRepository().getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        refreshApiCalling();
      }
    } catch (e) {
      debugPrint("❌ Product error: $e");
    } finally {
      isLoading(false);
    }
  }

  String getMonthNumber(String monthName) {
    List<String> monthNames = [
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

  void updateDate() {
    final now = DateTime.now();
    final currentMonth = DateFormat.MMMM().format(now);
    final currentYear = now.year.toString();
    updateSelection(context: "sales", month: currentMonth, year: currentYear);

    updateSelection(context: "target", month: currentMonth, year: currentYear);

    updateSelection(
        context: "dealerandinfluencer", month: currentMonth, year: currentYear);
    updateSelection(
        context: "creditnote", month: currentMonth, year: currentYear);
    updateSelection(
        context: "salesperformance", month: currentMonth, year: currentYear);
    updateSelection(
        context: "highestandlowestsellingproduct",
        month: currentMonth,
        year: currentYear);
    updateSelection(
        context: "customerperformance", month: currentMonth, year: currentYear);
  }

  void selectProductType(ProductModel value) {
    selectedProduct.value = value;
    refreshApiCalling();
  }

  void updateSelection({
    required String context,
    String? month,
    String? year,
  }) {
    if (context == "sales") {
      if (month != null) selectedMonth_salesandleadsummary.value = month;
      if (year != null) selectedYear_salesandleadsummary.value = year;
      Salesoverview_salesandleadsummary();
      Excelexport_totalsalesquantity();
      Excelexport_totalleadgenerated();
      Salesoverview_fiter_saleandleadsummary();
    } else if (context == "outstanding") {
      Salesoverview_outstanding();
    } else if (context == "target") {
      if (month != null) selectedMonth_target.value = month;
      if (year != null) selectedYear_target.value = year;
      Salesoverview_target();
    } else if (context == "dealerandinfluencer") {
      if (month != null) selectedMonth_dealerandinfluencer.value = month;
      if (year != null) selectedYear_dealerandinfluencer.value = year;
      Salesoverview_dealerandinfluencer();
    } else if (context == "creditnote") {
      if (month != null) selectedMonth_totalcreditnote.value = month;
      if (year != null) selectedYear_totalcreditnote.value = year;
      Salesoverview_totalcreditnote();
    } else if (context == "salesperformance") {
      if (month != null) selectedMonth_totalsalesperformance.value = month;
      if (year != null) selectedYear_totalsalesperformance.value = year;
      Salesoverview_totalsalesperformance();
    } else if (context == "highestandlowestsellingproduct") {
      if (month != null)
        selectedMonth_highestandlowestsellingproduct.value = month;
      if (year != null)
        selectedYear_highestandlowestsellingproduct.value = year;
      Salesoverview_Highestandlowest_sellingproduct();
    } else if (context == "customerperformance") {
      if (month != null) selectedMonth_customerperfomance.value = month;
      if (year != null) selectedYear_customerperformance.value = year;
      Salesoverview_customerperformance();
    }
  }

  select_Emptype(EmployeeType? data) {
    selecedEmployeeType.value = data;
    Salesoverview_target();
  }

  select_Emptype_salesperformance(EmployeeType? data) {
    seleced_Employeetype.value = data;
    Salesoverview_totalsalesperformance();
  }

  selectedregion(ModelsalesoverviewRegion? va) {
    selected_region.value = va;
    Salesoverview_totalsalesperformance();
  }

  void getCustomerType() async {
    try {
      final response = await Repository().getCustomerType();
      customerTypeList.value = response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> Salesoverview_salesandleadsummary() async {
    try {
      String monthCount =
          getMonthNumber(selectedMonth_salesandleadsummary.value);
      final response = await _repository.Salesoverview_salesandleadsummary(
          month: monthCount,
          year: selectedYear_salesandleadsummary.value,
          productId: selectedProduct.value.productId.toString());
      ModelSalesoverview_salesandleadsummary.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_fiter_saleandleadsummary() async {
    try {
      String monthCount =
          getMonthNumber(selectedMonth_salesandleadsummary.value);
      final response =
          await _repository.Salesoverview_salesandleadsummary_filter(
        month: monthCount,
        productId: selectedProduct.value.productId.toString(),
        year: selectedYear_salesandleadsummary.value,
        leadtype: leadType.value,
        customertype: customerType.value?.customerTypeId.toString() ?? "",
      );
      ModelSalesoverview_filtersalesandleadsummary.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_outstanding() async {
    try {
      final response = await _repository.Salesoverview_outstandingpayment(
          selectedProduct.value.productId.toString());
      ModelSalesoverview_outstandingpaymentcollection.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_target() async {
    try {
      String monthCount = getMonthNumber(selectedMonth_target.value);
      final response = await _repository.Salesoverview_target(
          month: monthCount,
          year: selectedYear_target.value,
          productId: selectedProduct.value.productId.toString(),
          employeeetypeid: selecedEmployeeType.value?.id ?? 1);
      ModelSalesoverview_target.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_gettotalstockinsight() async {
    try {
      isloading_stockinsight.value = true;
      final response = await _repository.Salesoverview_stockinsight(
          selectedProduct.value.productId.toString());
      ModelSalesoverview_totalstockinsight.value = response;
      sfdata =
          StockInsightSfGrid(dataitems: ModelSalesoverview_totalstockinsight);
      isloading_stockinsight.value = false;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_dealerandinfluencer() async {
    try {
      String monthCount =
          getMonthNumber(selectedMonth_dealerandinfluencer.value);
      final response = await _repository.Salesoverview_dealerandinfluencer(
        month: monthCount,
        productId: selectedProduct.value.productId.toString(),
        year: selectedYear_dealerandinfluencer.value,
      );
      // ModelSalesoverview_dea.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_totalcreditnote() async {
    try {
      String monthCount = getMonthNumber(selectedMonth_totalcreditnote.value);
      final response = await _repository.Salesoverview_totalcreditnote(
        month: monthCount,
        productId: selectedProduct.value.productId.toString(),
        year: selectedYear_totalcreditnote.value,
      );
      ModelSalesoverview_totalcreditnotes.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_getregion() async {
    try {
      final response = await _repository.Salesoverview_region();
      ModelSalesoverview_region_list.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_totalsalesperformance() async {
    try {
      isloading_salesperfomance.value = true;
      String monthCount =
          getMonthNumber(selectedMonth_totalsalesperformance.value);
      final response = await _repository.Salesoverview_totalsalesperformance(
        month: monthCount,
        year: selectedYear_totalsalesperformance.value,
        employeetypeid: seleced_Employeetype.value?.id ?? 1,
        productId: selectedProduct.value.productId.toString() ?? "",
        region: selected_region.value?.id ?? 1,
      );
      ModelSalesoverview_totalsalesperformance.value = response;
      sfdata_salesperformance = SalesPerformanceSfGrid(
          dataitems: ModelSalesoverview_totalsalesperformance);
      isloading_salesperfomance.value = false;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_Highestandlowest_sellingproduct() async {
    try {
      String monthCount =
          getMonthNumber(selectedMonth_highestandlowestsellingproduct.value);
      final response =
          await _repository.Salesoverview_highestandlowest_sellingproduct(
              month: monthCount,
              productId: selectedProduct.value.productId.toString() ?? "",
              year: selectedYear_highestandlowestsellingproduct.value);
      ModelSalesoverview_highestandlowestsellingproduct.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Salesoverview_customerperformance() async {
    try {
      String monthCount =
          getMonthNumber(selectedMonth_customerperfomance.value);
      final response = await _repository.Salesoverview_customerperformance(
          productId: selectedProduct.value.productId.toString() ?? "",
          month: monthCount,
          year: selectedYear_customerperformance.value);
      ModelSalesoverview_customerperformance.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Excelexport_totalsalesquantity() async {
    try {
      String monthCount =
          getMonthNumber(selectedMonth_salesandleadsummary.value);
      final response = await _repository.ExcelExport_totalsalesquantity(
          month: monthCount, year: selectedYear_salesandleadsummary.value);
      ModelExcelexport_totalsalesquantity.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Excelexport_totalleadgenerated() async {
    try {
      String monthCount =
          getMonthNumber(selectedMonth_salesandleadsummary.value);
      final response = await _repository.ExcelExport_totalleadgenerated(
          productId: selectedProduct.value.productId.toString(),
          month: monthCount,
          year: selectedYear_salesandleadsummary.value);
      ModelExcelexport_totalleadgenerated.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Excelexport_totaloutstandingpayment() async {
    try {
      final response = await _repository.Salesoverview_totaloutstanding_pdf(
          selectedProduct.value.productId.toString());
      ModelExcelexport_totaloutstandingpayment.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> Excelexport_TotalCollectionAgainstOutstandingPayment() async {
    try {
      final response = await _repository
          .Salesoverview_totalcollectionagainstoutstandingpayment_pdf(
              selectedProduct.value.productId.toString());
      ModelExcelexport_totalcollectionagainst_outstandingpayment.value =
          response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> Excelexport_TargetandAcheivement_Uniqueleads() async {
    try {
      final response =
          await _repository.Salesoverview_TargetandAcheivement_Uniqueleads_Pdf(
              selectedProduct.value.productId.toString());
      ModelExcelexport_targetacheivement_uniqueleads.value = response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> Excelexport_TargetandAcheivement_InfluencerVisit() async {
    try {
      final response = await _repository
          .Salesoverview_TargetandAcheivement_InfluencerVisit_Pdf(
              selectedProduct.value.productId.toString());

      ModelExcelexport_targetacheivement_influencervisit.value = response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> Excelexport_TargetandAcheivement_Ashiyanaa() async {
    try {
      final response =
          await _repository.Salesoverview_TargetandAcheivement_Ashiyana_Pdf(
              selectedProduct.value.productId.toString());
      ModelExcelexport_targetacheivement_ashiyanaa.value = response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> Excelexport_TargetandAcheivement_Product() async {
    try {
      final response =
          await _repository.Salesoverview_TargetandAcheivement_Product_Pdf(
              selectedProduct.value.productId.toString());
      ModelExcelexport_targetacheivement_product.value = response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> Excelexport_DealerVist() async {
    try {
      final response = await _repository.Salesoverview_DealerVisit_Pdf(
          selectedProduct.value.productId.toString());
      ModelExcelexport_dealervisit.value = response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> Excelexport_InfluencerVisit() async {
    try {
      final response = await _repository.Salesoverview_InfluencerVisit_Pdf(
          selectedProduct.value.productId.toString());
      ModelExcelexport_influencervisit.value = response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> Excelexport_TotalCreditNotes() async {
    try {
      final response =
          await _repository.Salesoverview_Total_Credit_Note_Amount_Pdf(
              selectedProduct.value.productId.toString());
      ModelExcelexport_totalcreditnotes.value = response;
    } catch (e) {
      debugPrint("Error while fetching data: $e");
      Get.snackbar("Error", "Failed to load data",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> exportDataGridToExcel_Salesperformance() async {
    if (ModelSalesoverview_totalsalesperformance.isEmpty) {
      Get.snackbar("No Data", "No sales performance data to export.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }
    try {
      await Excelexport_SalesPerformance().EXCELEXPORT_SALESPERFORMANCE_REPORTS(
        modeldata: ModelSalesoverview_totalsalesperformance.toList(),
      );
      Get.snackbar("Success", "Exported successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Export Failed", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> exportDataGridToExcel_TotalSalesQuantity() async {
    if (ModelExcelexport_totalsalesquantity.isEmpty) {
      Get.snackbar(
        "No Data",
        "No sales report data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final exporter = ExcelExportTotalSalesQuantity();
      await exporter.generateReport(
        data: ModelExcelexport_totalsalesquantity.toList(),
      );

      Get.snackbar(
        "Success",
        "Excel file exported successfully.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e, stackTrace) {
      debugPrint("Export Error: $e\n$stackTrace");
      Get.snackbar(
        "Export Failed",
        "An error occurred during export: ${e.toString()}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
    }
  }

  Future<void> exportDataGridToExcel_TotalLeadGenerated() async {
    if (ModelExcelexport_totalleadgenerated.isEmpty) {
      Get.snackbar(
        "No Data",
        "No lead report data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      for (var lead in ModelExcelexport_totalleadgenerated) {
        debugPrint(lead.toString());
      }
      final exporter = ExcelExportTotalLeadGenerated();
      await exporter.generateReport(
        data: ModelExcelexport_totalleadgenerated.toList(),
      );

      Get.snackbar(
        "Success",
        "Lead report exported successfully.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (error, stackTrace) {
      debugPrint("Lead Export Error: $error\n$stackTrace");

      Get.snackbar(
        "Export Failed",
        "An error occurred while exporting leads.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
    }
  }

  Future<void> exportDataGridToExcel_TotalOutstandingPayment() async {
    if (ModelExcelexport_totaloutstandingpayment.isEmpty) {
      Get.snackbar(
        "No Data",
        "No total outstanding payment data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }
    try {
      await ExcelexportTotalOutstandingPayment().exportReport(
        modelData: ModelExcelexport_totaloutstandingpayment.toList(),
      );
      Get.snackbar(
        "Success",
        "Exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void>
      exportDataGridToExcel_TotalCollectionAgainstOutstandingPayment() async {
    if (ModelExcelexport_totalcollectionagainst_outstandingpayment.isEmpty) {
      Get.snackbar(
        "No Data",
        "No total collection against outstanding payment data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }
    try {
      await ExcelExportTotalCollectionAgainstOutstandingPayment().exportReport(
        modelData:
            ModelExcelexport_totalcollectionagainst_outstandingpayment.toList(),
      );

      Get.snackbar(
        "Success",
        "Exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> exportDataGridToExcel_Target_Uniqueleads() async {
    if (ModelExcelexport_targetacheivement_uniqueleads.isEmpty) {
      Get.snackbar(
        "No Data",
        "No target unique leads data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      await ExcelexportTargetandAchievementUniqueleadsReports().generateExcel(
        modelData: ModelExcelexport_targetacheivement_uniqueleads.toList(),
      );
      Get.snackbar(
        "Success",
        "Exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> exportDataGridToExcel_Target_Influencervisit() async {
    if (ModelExcelexport_targetacheivement_influencervisit.isEmpty) {
      Get.snackbar("No Data", "No target influencer visit data to export.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }
    try {
      await Excelexport_TargetandAcheivement_Influencervisit()
          .EXCELEXPORT_TARGETACHEIVEMENT_INFLUENCERVISIT_REPORTS(
        modeldata: ModelExcelexport_targetacheivement_influencervisit.toList(),
      );
      Get.snackbar("Success", "Exported successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Export Failed", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> exportDataGridToExcelTargetAshiyanaa() async {
    if (ModelExcelexport_targetacheivement_ashiyanaa.isEmpty) {
      Get.snackbar(
        "No Data",
        "No target ashiyanaa data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }
    try {
      await ExcelExportTargetAchievementAshiyanaa().generateReport(
        modelData: ModelExcelexport_targetacheivement_ashiyanaa.toList(),
      );
      Get.snackbar(
        "Success",
        "Exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> exportDataGridToExcelTargetProduct() async {
    if (ModelExcelexport_targetacheivement_product.isEmpty) {
      Get.snackbar(
        "No Data",
        "No target product data available to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      await ExcelExportTargetAchievementProducts().generateReport(
        modelData: ModelExcelexport_targetacheivement_product.toList(),
      );

      Get.snackbar(
        "Success",
        "Excel file exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> exportDataGridToExcelDealerVisit() async {
    if (ModelExcelexport_dealervisit.isEmpty) {
      Get.snackbar("No Data", "No dealer visit data to export.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    try {
      final exporter = ExcelExportDealerVisit();
      await exporter.generateReport(
        data: ModelExcelexport_dealervisit.toList(),
      );
      Get.snackbar("Success", "Exported successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Export Failed", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> exportDataGridToExcel_InfluencerVisit() async {
    if (ModelExcelexport_influencervisit.isEmpty) {
      Get.snackbar(
        "No Data",
        "No influencer visit data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      await ExcelExportInfluencerVisit().generateReport(
        modelData: ModelExcelexport_influencervisit.toList(),
      );
      Get.snackbar(
        "Success",
        "Exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Export Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> exportDataGridToExcelTotalCreditNoteAmount() async {
    if (ModelExcelexport_totalcreditnotes.isEmpty) {
      Get.snackbar(
        "No Data",
        "No data to export.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    try {
      await ExcelExportTotalCreditNotes().generateReport(
        modelData: ModelExcelexport_totalcreditnotes.toList(),
      );

      Get.snackbar(
        "Success",
        "Exported successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } catch (error) {
      Get.snackbar(
        "Export Failed",
        error.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
      );
    }
  }
}

class EmployeeType {
  int id;
  String name;
  EmployeeType({required this.id, required this.name});
}
