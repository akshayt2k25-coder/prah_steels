// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/Se/core/widget/status_button.dart';
// import 'package:prabhusteels/Dealer/Feature/create_order/view/dealers_create_order_screen.dart';
//
// class StockOverDetsiledViewScreen extends StatelessWidget {
//   const StockOverDetsiledViewScreen({super.key});
//   static const routeName = "/stockOverDetsiledViewScreen";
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
//                   // StockListCard(
//                   //   image: NetworkImage(
//                   //       "https://s3-alpha-sig.figma.com/img/3870/635b/5f76ec66c9037529f626b9db6eaee22a?Expires=1737936000&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=PGs2wufwt~x~ps3o0OI1kRDHbMQjabWeLdmmsG2TilH6~cu566mNd~1Na1ibViQoLzM5VIclZc2QM~s2XnEyZ5Sod-p7fHtqLEY20Pc5Mi9Fj-1bYvSnkJs97L1MumXfTGWI~YYkrk6Q6MoNQ7lxAbHXmU05VOOKgdiNPwKXwFQ2ykSwc1ZcktezH4NGfDgPvH6VrPY1y1NZX6MmnrCcESajWIQQZm9T7qxHjl1ljTQSnKPuKHVkZQjupAJZVUQrhOV-twmh6PF6tIq5JfIKxipxFVHE72qcAM0m3egG4vEhJyOdskg2dVFs7TsoGprWy92QTff~nc2ibxgqIRaxLA__"),
//                   //   title: "6mm Bars",
//                   //   subtitle: "TATA TISCON",
//                   //   productCode: "1000198",
//                   //   onTap: () {},
//                   // ),
//                   gap2,
//                   SizedBox(
//                     width: MediaQuery.of(context).size.width,
//                     child: Row(
//                       children: [
//                         AppTexts.fw4fz4("Availability Status",
//                             fontSize: 12.sp,
//                             color: AppColors.secondary.withOpacity(.7)),
//                         Spacer(),
//                         StatusButoon(
//                           text: "In Stock",
//                         )
//                       ],
//                     ),
//                   ),
//                   gap2,
//                   rowTextsCommon("Category", "TMT Bars"),
//                   rowTextsCommon("Quantity", "50 Ton"),
//                   AppTexts.boldMediumHeading("Specifications"),
//                   gap2,
//                   CommonCurvedContentContainer(
//    backgroundColor: AppColors.primary,
//                     children: [
//                       rowTextsCommon("Material", "Carbon Steel"),
//                       rowTextsCommon("Grade", "Fe 550SD"),
//                       rowTextsCommon(
//                         "Length ",
//                         "0.89 kg per meter ",
//                       ),
//                       rowTextsCommon(
//                         "Length ",
//                         "12mm ",
//                       ),
//                       rowTextsCommon(
//                         "Weight ",
//                         "0.89 kg per meter ",
//                       ),
//                       rowTextsCommon(
//                         "Coating ",
//                         "Corrosion- Resistant Finish",
//                       ),
//                       rowTextsCommon(
//                         "Standard Compliance ",
//                         "IS:1786",
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.boldHeadingText("Pricing Information",
//                       fontSize: 16.sp),
//                   gap2,
//                   rowTextsCommon("Price", "$rupee 184 per 12-meter piece"),
//                   AppButton(text: "Order Now")
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
