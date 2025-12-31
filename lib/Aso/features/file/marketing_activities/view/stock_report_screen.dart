import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';

class StockReportAsoScreen extends StatefulWidget {
  const StockReportAsoScreen({super.key});
  static const routeName = "/stockReportAsoScreen";

  @override
  State<StockReportAsoScreen> createState() => _StockReportAsoScreenState();
}

class _StockReportAsoScreenState extends State<StockReportAsoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CusttomCommonAppBAr(appBArName: "Stock Report"),
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacings.marginWidth,
                vertical: AppSpacings.marginWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.fw4fz4(
                      "The list below displays the stock report of the items.",
                      fontSize: 12.sp),
                  gap2,
                  Row(
                    children: [
                      Expanded(
                        child: NewInputCard(
                          label: "DD/MM/YYY",
                          showValidator: true, suffixIcon: Icons.calendar_month,
                          validatorMessage: "Please enter payment date",
                          controller: TextEditingController(),
                          title: "Payment Date", height: 80,
                          validator: (value) {
                            return null;
                          },
                          // maxLines: 3,
                        ),
                      ),
                      SizedBox(width: AppSpacings.small16),
                      Expanded(
                        child: CustomDropDownWidget<String>(
                          title: "Dealer",
                          suffixIconData: Icons.keyboard_arrow_down,
                          getItemTAble: (ak) => ak,
                          hintText: "DO123456",
                          onSuffixIcon: () {},
                          onChanged: (va) {},
                          itemList: const ["business", "non-business"],
                          selectedItem: "",
                        ),
                      ),
                      SizedBox(width: AppSpacings.small16),
                      Padding(
                        padding: EdgeInsets.only(top: 22.h),
                        child: AppButton(
                          text: "",
                          iconData: Icons.cached,
                        ),
                      )
                    ],
                  ),
                  gap2,
                  // Expanded(
                  //   child: Container(
                  //     color: Colors.red,
                  //     child: SfDataGrid(
                  //       source: employeeDataSource,
                  //       columnWidthMode: ColumnWidthMode.fill,
                  //       columns: <GridColumn>[
                  //         GridColumn(
                  //             columnName: 'id',
                  //             label: Container(
                  //                 padding: EdgeInsets.all(16.0),
                  //                 alignment: Alignment.center,
                  //                 child: Text(
                  //                   'ID',
                  //                 ))),
                  //         GridColumn(
                  //             columnName: 'name',
                  //             label: Container(
                  //                 padding: EdgeInsets.all(8.0),
                  //                 alignment: Alignment.center,
                  //                 child: Text('Name'))),
                  //         GridColumn(
                  //             columnName: 'designation',
                  //             label: Container(
                  //                 padding: EdgeInsets.all(8.0),
                  //                 alignment: Alignment.center,
                  //                 child: Text(
                  //                   'Designation',
                  //                   overflow: TextOverflow.ellipsis,
                  //                 ))),
                  //         GridColumn(
                  //             columnName: 'salary',
                  //             label: Container(
                  //                 padding: EdgeInsets.all(8.0),
                  //                 alignment: Alignment.center,
                  //                 child: Text('Salary'))),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}

// List<Employee> getEmployeeData() {
//   return [
//     Employee(10001, 'James', 'Project Lead', 20000),
//     Employee(10002, 'Kathryn', 'Manager', 30000),
//     Employee(10003, 'Lara', 'Developer', 15000),
//     Employee(10004, 'Michael', 'Designer', 15000),
//     Employee(10005, 'Martin', 'Developer', 15000),
//     Employee(10006, 'Newberry', 'Developer', 15000),
//     Employee(10007, 'Balnc', 'Developer', 15000),
//     Employee(10008, 'Perry', 'Developer', 15000),
//     Employee(10009, 'Gable', 'Developer', 15000),
//     Employee(10010, 'Grimes', 'Developer', 15000)
//   ];
// }

// /// Custom business object class which contains properties to hold the detailed
// /// information about the employee which will be rendered in datagrid.
// class Employee {
//   /// Creates the employee class with required details.
//   Employee(this.id, this.name, this.designation, this.salary);

//   /// Id of an employee.
//   final int id;

//   /// Name of an employee.
//   final String name;

//   /// Designation of an employee.
//   final String designation;

//   /// Salary of an employee.
//   final int salary;
// }

// /// An object to set the employee collection data source to the datagrid. This
// /// is used to map the employee data to the datagrid widget.
// class EmployeeDataSource extends DataGridSource {
//   /// Creates the employee data source class with required details.
//   EmployeeDataSource({required List<Employee> employeeData}) {
//     _employeeData = employeeData
//         .map<DataGridRow>((e) => DataGridRow(cells: [
//               DataGridCell<int>(columnName: 'id', value: e.id),
//               DataGridCell<String>(columnName: 'name', value: e.name),
//               DataGridCell<String>(
//                   columnName: 'designation', value: e.designation),
//               DataGridCell<int>(columnName: 'salary', value: e.salary),
//             ]))
//         .toList();
//   }

//   List<DataGridRow> _employeeData = [];

//   @override
//   List<DataGridRow> get rows => _employeeData;

//   @override
//   DataGridRowAdapter buildRow(DataGridRow row) {
//     return DataGridRowAdapter(
//         cells: row.getCells().map<Widget>((e) {
//       return Container(
//         alignment: Alignment.center,
//         padding: EdgeInsets.all(8.0),
//         child: Text(e.value.toString()),
//       );
//     }).toList());
//   }
// }
