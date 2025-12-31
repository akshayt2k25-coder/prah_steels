import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/core/widgets/employee_name_search.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/model_sales_target_&_acheivement.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/target_model.dart';

class SalesTargetAchievementController extends GetxController {
  final DsmRepository _repository = DsmRepository();

  /// Observables
  final RxString selectedMonth = ''.obs;
  final RxString selectedYear = ''.obs;
  final RxString filterValue = '1'.obs;

  final Rxn<TargetModel> dataModel = Rxn<TargetModel>();
  final Rxn<EmployeeModel> selectedEmployee = Rxn<EmployeeModel>();

  final employeeController = TextEditingController();
  final GlobalKey<SearchEmployeeByNmaeState> employeeStateKey =
      GlobalKey<SearchEmployeeByNmaeState>();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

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

  /// Convert full month name to month number (e.g., "February" → "2")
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

  /// Called when month is selected
  void selectMonth(String month) {
    if (month != selectedMonth.value) {
      selectedMonth.value = month;
      getTargetReport();
    }
  }

  /// Called when year is selected
  void selectYear(String year) {
    if (year != selectedYear.value) {
      selectedYear.value = year;
      getTargetReport();
    }
  }

  Future<void> getProducts() async {
    debugPrint("📦 Fetching products...");
    try {
      final response = await _repository.getProducts();
      productsList.assignAll(response);

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        await getTargetReport();
      }
    } catch (e) {
      debugPrint("❌ Product fetch error: $e");
      errorMessage("Failed to load products");
    }
  }

  void selectProductType(ProductModel value) {
    if (selectedProduct.value.productId == value.productId) return;
    selectedProduct.value = value;
    getTargetReport();
  }

  /// Handle filter change (like employee / dealer / region)
  void changeFilter(String value) {
    if (value != filterValue.value) {
      filterValue.value = value;
      clearData();
    }
  }

  /// Clear all employee-related selections and data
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
      getTargetReport();
    } else {
      selectedEmployee.value = null;
      employeeController.clear();
    }
  }

  /// Fetch sales target and achievement report
  Future<void> getTargetReport() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final monthNumber = _getMonthNumber(selectedMonth.value);

      final response = await _repository.getTargetReport(
        month: monthNumber,
        year: selectedYear.value,
        id: selectedEmployee.value?.employeeId ?? 0,
        productid: selectedProduct.value.productId.toString()
      );

      dataModel.value = response;
    } catch (e, stack) {
      debugPrint('❌ Error in getTargetReport: $e');
      debugPrintStack(stackTrace: stack);
      errorMessage.value = 'Failed to fetch report. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
}

// class Salestargetacheivementontrolller extends GetxController {
//   late final _repository = DsmRepository();
//   RxString selectedMonth = 'February'.obs;
//   RxString selectedYear = '2025'.obs;
//   var dataModels = Rxn<TargetModel>();
//   var filterValue = "1".obs;
//   var employeeController = TextEditingController().obs;
//   var employeeData = Rxn<EmployeeModel>(); // Nullable
//   final GlobalKey<SearchEmployeeByNmaeState> employeeState =
//       GlobalKey<SearchEmployeeByNmaeState>();
//   @override
//   void onInit() {
//     updateDate();
//     // getTargetReport();
//     super.onInit();
//   }

//   String getMonthNumber(String monthName) {
//     List<String> monthNames = [
//       'January',
//       'February',
//       'March',
//       'April',
//       'May',
//       'June',
//       'July',
//       'August',
//       'September',
//       'October',
//       'November',
//       'December'
//     ];

//     return (monthNames.indexOf(monthName) + 1).toString();
//   }

//   // dataSelection(List<EmployeeModel> model) {
//   //   if (model.isNotEmpty == true) {
//   //    employeeData.value = model[0];
//   //     employeeController.value.text=model[0].name??"";
//   //   } else {
//   //     employeeData.value = EmployeeModel();
//   //     employeeController.value.clear();
//   //   }
//   // }

//   void updateDate() {
//     final now = DateTime.now();
//     selectedYear.value = now.year.toString();
//     selectedMonth.value = DateFormat.MMMM().format(now);
//   }

//   selectMonthFunc(String month) {
//     selectedMonth.value = month;
//     getTargetReport();
//   }

//   selectYearFunc(String year) {
//     selectedYear.value = year;
//     getTargetReport();
//   }

//   filterFunction(String va) {
//     if (va != filterValue) {
//       filterValue.value = va;
//       clear();
//     }
//   }

//   clear() {
//     employeeController.value.clear();
//     employeeData.value = null;
//     dataModels.value = null;
//     employeeState.currentState?.clearList();
//   }

//   void dataSelection(List<EmployeeModel> model) {
//     if (model.isNotEmpty == true) {
//       employeeData.value = model[0];

//       employeeController.value.text = model[0].name ?? "";
//       getTargetReport();
//     } else {
//       employeeData.value = EmployeeModel();
//       employeeController.value.clear();
//     }
//   }

//   Future<void> getTargetReport() async {
//     try {
//       String monthCount = getMonthNumber(selectedMonth.value);

//       final response = await _repository.getTargetReport(
//           month: monthCount,
//           year: selectedYear.value,
//           id: employeeData.value?.employeeId ?? 0);
//       dataModels.value = response;
//     } catch (e) {
//       debugPrint("the error isHere$e");
//     }
//   }
// }
