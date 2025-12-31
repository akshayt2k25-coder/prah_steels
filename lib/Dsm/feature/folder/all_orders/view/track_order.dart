// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart'; // Import this for date formatting
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';

// class DsmtrackOrder extends StatefulWidget {
//   static const routeName = "/rsmtrackOrder";

//   const DsmtrackOrder({super.key});

//   @override
//   _MyStepperPageState createState() => _MyStepperPageState();
// }

// class _MyStepperPageState extends State<DsmtrackOrder> {
//   int _index = 0; // To track the current step

//   // Method to format the date
//   String getFormattedDate() {
//     return DateFormat('yyyy-MM-dd')
//         .format(DateTime.now()); // Format date as YYYY-MM-DD
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "TRACK ORDER"),
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Stepper(
//               currentStep: _index,
//               onStepTapped: (int index) {
//                 setState(() {
//                   _index = index; // Update the current step when tapped
//                 });
//               },
//               controlsBuilder: (BuildContext context, ControlsDetails details) {
//                 return SizedBox
//                     .shrink(); // Removes the Continue and Cancel buttons
//               },
//               steps: <Step>[
//                 Step(
//                   title: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       const Text('Account Pending'),
//                       Spacer(),
//                       Text('18 - NOV-2024'),
//                     ],
//                   ),
//                   content: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           AppTexts.heading('Your order is pending.',
//                               fontSize: 12.sp),
//                           Text(
//                             getFormattedDate(),
//                             style: const TextStyle(
//                                 fontWeight:
//                                     FontWeight.bold), // Styling for the date
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 8.0),
//                       const Text(
//                         'Details: Your order is currently pending due to payment verification. Please check your payment status.',
//                         style: TextStyle(fontSize: 14, color: Colors.grey),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Step(
//                   title: Row(
//                     children: [
//                       const Text('Dispatched'),
//                       Spacer(),
//                       Text('18 - NOV-2024'),
//                     ],
//                   ),
//                   content: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           AppTexts.heading('Your order has been dispatched.',
//                               fontSize: 12.sp),
//                           Text(
//                             getFormattedDate(),
//                             style: const TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 8.0),
//                       const Text(
//                         'Details: Your order has been dispatched from the warehouse and is on its way to the delivery center.',
//                         style: TextStyle(fontSize: 14, color: Colors.grey),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Step(
//                   title: Row(
//                     children: [
//                       const Text('In Transit'),
//                       Spacer(),
//                       Text('18 - NOV-2024'),
//                     ],
//                   ),
//                   content: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           AppTexts.heading('Your order is in transit.',
//                               fontSize: 12.sp),
//                           Text(
//                             getFormattedDate(),
//                             style: const TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 8.0),
//                       const Text(
//                         'Details: Your order is on the way and is expected to reach your location soon. Please stay tuned for updates.',
//                         style: TextStyle(fontSize: 14, color: Colors.grey),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Step(
//                   title: Row(
//                     children: [
//                       const Text('Delivered'),
//                       Spacer(),
//                       Text('18 - NOV-2024'),
//                     ],
//                   ),
//                   content: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           AppTexts.heading('Your order has been delivered.',
//                               fontSize: 12.sp),
//                           Text(
//                             getFormattedDate(),
//                             style: const TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
