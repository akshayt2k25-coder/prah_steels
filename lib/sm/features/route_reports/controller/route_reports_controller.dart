import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Sm/repositorysm.dart';
import 'package:prabhusteels/core/widgets/employee_name_search.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports_employee.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/model_sales_target_&_acheivement.dart';

class Routereportoverviewcontrolller extends GetxController {
  late final _repository = SmRepository();
  var filterValue = "1".obs;
  var selectedProductid = ''.obs;
  var productsList = <ProductModel>[].obs;
  var selectedProduct = ProductModel().obs;
  var modelroutereport = <Modelsmroutereport>[].obs;
  RxList<Modelroutereportemplyee> employeeList =
      <Modelroutereportemplyee>[].obs;
  var modelroutereportemployee = Modelroutereportemplyee().obs;
  var employeeController = TextEditingController().obs;
  final GlobalKey<SearchEmployeeByNmaeState> employeeState =
      GlobalKey<SearchEmployeeByNmaeState>();
  var employeeData = Rxn<EmployeeModel>();

  final RxString selectedMonth = DateFormat('MMMM').format(DateTime.now()).obs;
  final RxString selectedYear = DateTime.now().year.toString().obs;
  @override
  void onInit() {
    updateDate();
    getProducts();
    // getroutereports();
    super.onInit();
  }

  void dataSelection(List<EmployeeModel> model) {
    if (model.isNotEmpty == true) {
      employeeData.value = model[0];
      employeeController.value.text = model[0].name ?? "";
      getroutereports();
    } else {
      employeeData.value = EmployeeModel();
      employeeController.value.clear();
    }
  }

  bool isEmployeeSelected() {
    return employeeData.value?.employeeId != null;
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
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  selectMonthFunc(String month) {
    selectedMonth.value = month;
    getroutereports();
  }

  selectYearFunc(String year) {
    selectedYear.value = year;
    getroutereports();
  }

  filterFunction(String va) {
    filterValue.value = va;
    clear();
  }

  clear() {
    employeeController.value.clear();
    employeeData.value = null;
    employeeData.value = null;
    employeeState.currentState?.clearList();
  }

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        selectedProductid.value = selectedProduct.value.productId.toString();
        // getroutereports();
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  selectProductType(ProductModel value) {
    selectedProduct.value = value;
    getroutereports();
  }

  Future<void> getroutereports() async {
    try {
      if (isEmployeeSelected()) {
        String monthCount = getMonthNumber(selectedMonth.value);
        final response = await _repository.getrouteReports(
            id: employeeData.value?.employeeId?.toString() ?? '1',
            month: monthCount,
            year: selectedYear.value,
            productId: selectedProduct.value.productId.toString());
        modelroutereport.value = response;
      } else {
        Get.snackbar("Select Employee", "Please select an employee first");
      }
    } catch (e) {
      debugPrint("the error isHere$e");
    }
  }
}
