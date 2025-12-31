// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/Aso/features/unwanted_file/stock_over_view/view/stock_over_view_detailed.dart';
// import 'package:prabhusteels/Aso/features/unwanted_file/stock_over_view/widget/stock_list_card.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';

// class StockOverViewListingScreen extends StatelessWidget {
//   StockOverViewListingScreen({super.key});
//   static const routeName = "/StockOverViewListingScreen";
//   List<Map<String, dynamic>> itemList = [
//     {
//       'imageUrl':
//           "https://s3-alpha-sig.figma.com/img/3870/635b/5f76ec66c9037529f626b9db6eaee22a?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=O3jt-RcaNYeOB0QDg5UBGH8nmNb9oSE1HJqQiWvD0Q~~1I2wrpe1zbAv8KM3zqYTbrNEDal18gGDzzj8UB8ZFVX0z3IlrdVbpPxJabZjnmKxlgOLk2olrHLO6h3NDsZDj~-rFndN3rFzEdAeaqkdOS10feq7fznhe43yRj-vaNtgICGmRJvopdpbnOibB4idWsBzkMp1stsUT9cj60tzgZss6t~paD0JXxEfl2L3RvkP5aMwJ4VBhIuUppQ~1jUUzg75StuzAEB0KjPv3C1Y1JB484GLP6A-TJdE5EQNukCRcvUP07tA5Qp55v-2FOT0sPrKYDmzLoBlfh-OD6hKQw__",
//       'title': '6mm Bars',
//       'subTitle': '6mm Bars',
//       'productCode': 'alice@example.com',
//       'status': "Low Stock",
//     },
//     {
//       'imageUrl':
//           "https://s3-alpha-sig.figma.com/img/3870/635b/5f76ec66c9037529f626b9db6eaee22a?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=O3jt-RcaNYeOB0QDg5UBGH8nmNb9oSE1HJqQiWvD0Q~~1I2wrpe1zbAv8KM3zqYTbrNEDal18gGDzzj8UB8ZFVX0z3IlrdVbpPxJabZjnmKxlgOLk2olrHLO6h3NDsZDj~-rFndN3rFzEdAeaqkdOS10feq7fznhe43yRj-vaNtgICGmRJvopdpbnOibB4idWsBzkMp1stsUT9cj60tzgZss6t~paD0JXxEfl2L3RvkP5aMwJ4VBhIuUppQ~1jUUzg75StuzAEB0KjPv3C1Y1JB484GLP6A-TJdE5EQNukCRcvUP07tA5Qp55v-2FOT0sPrKYDmzLoBlfh-OD6hKQw__",
//       'title': '6mm Bars',
//       'subTitle': '6mm Bars',
//       'productCode': 'alice@example.com',
//       'status': "In Stock",
//     },
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CusttomCommonAppBAr(
//             appBArName: "Stock Overview",
//             trailingIcon: Icons.tune,
//             trailingPress: () {},
//           ),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildInputField(TextEditingController(), () {}),
//                   ReusableListViewBuilder(
//                     itemList: itemList,
//                     itemBuilder: (context, index) {
//                       return StockListCard(
//                         image: NetworkImage(itemList[index]['imageUrl']),
//                         title: itemList[index]['title'],
//                         subtitle: itemList[index]['subTitle'],
//                         productCode: itemList[index]['productCode'],
//                         status: itemList[index]['status'],
//                         trailing: Icon(
//                           Icons.arrow_forward_ios,
//                           size: 17.sp,
//                         ),
//                         onTap: () {
//                           Get.toNamed(StockOverDetsiledViewScreen.routeName);
//                         },
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }

// Widget _buildInputField(
//   TextEditingController controller,
//   Function onSend,
// ) {
//   var border = OutlineInputBorder(
//     borderSide: BorderSide(color: AppColors.hintTextGrey),
//     borderRadius: BorderRadius.circular(15),
//   );
//   return Column(
//     children: [
//       Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Row(
//           children: <Widget>[
//             Expanded(
//               child: TextField(
//                 controller: controller,
//                 // focusNode: focusnode,
//                 onTap: () {},
//                 onChanged: (val) {},
//                 style: const TextStyle(
//                   decoration: TextDecoration.none,
//                   decorationThickness: 0,
//                 ),
//                 decoration: InputDecoration(
//                   contentPadding:
//                       const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
//                   hintText: "RecSearch by Product name...",
//                   hintStyle: GoogleFonts.poppins(
//                       fontSize: 12.5.sp,
//                       color: AppColors.hintTextGrey.withOpacity(.75)),
//                   filled: true,
//                   fillColor: AppColors.primary,
//                   border: border,
//                   errorBorder: border,
//                   enabledBorder: border,
//                   focusedBorder: border,
//                   prefixIcon: IconButton(
//                     icon: Icon(
//                       Icons.search,
//                       color: AppColors.hintTextGrey,
//                       size: 24.sp,
//                     ),
//                     onPressed: () {},
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ],
//   );
// }
