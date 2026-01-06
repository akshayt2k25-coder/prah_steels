import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/sm/repositorysm.dart';
import 'package:prabhusteels/core/widgets/employee_name_search.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/target_model.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/model_sales_target_&_acheivement.dart';

class SalesTargetAchievementController extends GetxController {
   final SmRepository _repository = SmRepository();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString selectedMonth = DateFormat('MMMM').format(DateTime.now()).obs;
  final RxString selectedYear = DateTime.now().year.toString().obs;
  final RxString filterValue = '1'.obs;
  final employeeController = TextEditingController();
  final GlobalKey<SearchEmployeeByNmaeState> employeeStateKey =
      GlobalKey<SearchEmployeeByNmaeState>();
  final Rxn<TargetModel> dataModel = Rxn<TargetModel>();
  final Rxn<EmployeeModel> selectedEmployee = Rxn<EmployeeModel>();

  final RxList<ProductModel> productsList = <ProductModel>[].obs;
  final Rx<ProductModel> selectedProduct = ProductModel().obs;


  @override
  void onInit() {
    super.onInit();
    _initializeDate();
    getProducts();
  }

  /// Set the default selected month and year to current date
  void _initializeDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  String _getMonthNumber(String monthName) {
    const months = [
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
    final index = months.indexOf(monthName);
    return index == -1 ? '1' : (index + 1).toString();
  }

  void selectMonth(String month) {
    if (month != selectedMonth.value) {
      selectedMonth.value = month;
      getSalesTargetReport();
    }
  }

  void selectYear(String year) {
    if (year != selectedYear.value) {
      selectedYear.value = year;
      getSalesTargetReport();
    }
  }

  Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        await getSalesTargetReport();
      }
    } catch (e) {
      debugPrint("❌ Product fetch error: $e");
      errorMessage("Failed to load products");
    }
  }

  void selectProductType(ProductModel value) {
    if (selectedProduct.value.productId == value.productId) return;
    selectedProduct.value = value;
    getSalesTargetReport();
  }

  /// Handle filter change (like employee / dealer / region)
  void changeFilter(String value) {
    if (value != filterValue.value) {
      filterValue.value = value;
      clearData();
    }
  }

  void clearData() {
    employeeController.clear();
    selectedEmployee.value = null;
    dataModel.value = null;
    employeeStateKey.currentState?.clearList();
  }

  /// Called when employee is selected from search
  void onEmployeeSelected(List<EmployeeModel> employees) {
    if (employees.isNotEmpty) {
      final employee = employees.first;
      selectedEmployee.value = employee;
      employeeController.text = employee.name ?? '';
      getSalesTargetReport();
    } else {
      selectedEmployee.value = null;
      employeeController.clear();
    }
  }

  /// Fetch sales target and achievement report
  Future<void> getSalesTargetReport() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final monthNumber = _getMonthNumber(selectedMonth.value);

      final response = await _repository.getSalesTargetReport(
          month: monthNumber,
          year: selectedYear.value,
          id: selectedEmployee.value?.employeeId ?? 0,
          productcode: selectedProduct.value.productCode.toString());
        
      dataModel.value = response;
    } catch (e, stack) {
      debugPrint('❌ Error in getSalesTargetReport: $e');
      debugPrintStack(stackTrace: stack);
      errorMessage.value = 'Failed to fetch report. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
}
