import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_route.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_district.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';

class CreateLeadScreen extends StatelessWidget {
  CreateLeadScreen({super.key});
  static const routeName = "/createLeadScreen";
  late final _controller = Get.find<CreateLeadController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CusttomCommonAppBAr(appBArName: "Create Lead"),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Form(
                  key: _controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      greyContentText(
                          "Enter the customer's details in the fields below."),
                      gap2,
                      Obx(() {
                        return CustomDropDownWidget<ModelCustomerType>(
                          title: "Customer Type ",
                          suffixIconData: Icons.keyboard_arrow_down,
                          getItemTAble: (ak) => ak.customerTypeName ?? "",
                          hintText: "Select Customer Type",
                          onSuffixIcon: () {},
                          isValidator: true,
                          onChanged: (va) {
                            _controller.customerType.value = va;
                          },
                          itemList: _controller.customerTypeList.value,
                          selectedItem: _controller.customerType.value,
                        );
                      }),
                      gap2,
                      NewInputCard(
                        label: "Enter Customer Name",
                        showValidator: true,
                        validatorMessage: "Enter Customer Name ",
                        controller: _controller.customerNameContoller,
                        title: "Customer Name ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter Address ",
                        showValidator: true,
                        validatorMessage: "Enter Full Address ",
                        controller: _controller.addressContoller,
                        title: "Address ", height: 80,
                        // maxLines: 3,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter City ",
                        showValidator: true,
                        validatorMessage: "Enter City ",
                        controller: _controller.cityContoller,
                        title: "City ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter Location ",
                        showValidator: true,
                        validatorMessage: "Enter Location ",
                        controller: _controller.locationContoller,
                        title: "Location ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter Phone Number ",
                        showValidator: true,
                        validatorMessage: "Enter Phone Number ",
                        formatter: true,
                        controller: _controller.phoneContoller,
                        title: "Phone ",
                        height: 80,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Enter Phone Number";
                          }
                          if (value.trim().length != 10) {
                            return "Phone number must be exactly 10 digits";
                          }
                          return null;
                        },
                      ),
                      gap2,
                      Obx(() {
                        return CustomDropDownWidget<ModelDistrict>(
                          title: "District ",
                          suffixIconData: Icons.keyboard_arrow_down,
                          getItemTAble: (ak) => ak.districtName ?? "",
                          hintText: "Select District ",
                          isValidator: true,
                          onSuffixIcon: () {},
                          onChanged: (va) {
                            _controller.selectdistrict(va!);
                          },
                          itemList: _controller.districtList.value,
                          selectedItem: _controller.district.value,
                        );
                      }),
                      gap2,
                      Obx(
                        () {
                          return CustomDropDownWidget<ModelRoute>(
                            title: "Route ",
                            suffixIconData: Icons.keyboard_arrow_down,
                            getItemTAble: (ak) =>
                                "${ak.routeName ?? ''} - ${ak.locations ?? ''}",
                            hintText: "Select Route ",
                            isValidator: true,
                            onSuffixIcon: () {},
                            onChanged: (va) {
                              _controller.selectroute(va!);
                            },
                            itemList: _controller.routesList.value,
                            selectedItem: _controller.route.value,
                          );
                        },
                      ),
                      gap2,
                      AppButton(
                        text: "Continue",
                        backgroundColor: AppColors.secondaryThem,
                        onPressed: () {
                          _controller.continuePress();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
 }
// class CreateLeadScreen extends StatefulWidget {
//   static const routeName = "/createLeadScreen";
//   @override
//   _MyAnimationState createState() => _MyAnimationState();
// }

// class _MyAnimationState extends  State<CreateLeadScreen> {
// //   bool _isPressed = false;

// //   void _togglePressed() {
// //     setState(() {
// //       _isPressed = !_isPressed;
// //     });
// //   }
// // Widget build(BuildContext context) {
// //     return MaterialApp(
// //       home: Scaffold(
// //         appBar: AppBar(
// //           title: const Text('Color and Position Change'),
// //         ),
// //         body: Center(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               AnimatedContainer(
// //                 duration: const Duration(seconds: 1),
// //                 height: 200.0,
// //                 width: 200.0,
// //                 margin: EdgeInsets.only(
// //                   top: _isPressed ? 70.0 : 0.0,
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: _isPressed ? Colors.blue : Colors.red,
// //                   borderRadius: BorderRadius.circular(_isPressed ? 50.0 : 0.0),
// //                 ),
// //               ),
// //               const SizedBox(height: 20.0),
// //               ElevatedButton(
// //                 onPressed: _togglePressed,
// //                 child: const Text('ANIMATE'),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
//  // }
//    double width = 100;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: AnimatedContainer(
//           duration: Duration(seconds: 1),
//           width: width,
//           height: 100,
//           color: Colors.blue,
//           child: Text('Animate'),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             width = width == 100 ? 200 : 100;
//           });
//         },
//         child: Icon(Icons.play_arrow),
//       ),
//     );
//   }
// }

