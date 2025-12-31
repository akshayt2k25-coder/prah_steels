// import 'package:flutter/material.dart';
// import 'package:prabhusteels/Se/feature/home/controller/paymentcontroller.dart';

// class PaymentPage extends StatefulWidget {
//   const PaymentPage({Key? key}) : super(key: key);
//     static const routeName = "/paymentpage";

//   @override
//   _PaymentPageState createState() => _PaymentPageState();
// }

// class _PaymentPageState extends State<PaymentPage> {
//   final PaymentController _paymentController = PaymentController();

//   @override
//   void initState() {
//     super.initState();
//     _paymentController.initRazorpay();
//   }

//   @override
//   void dispose() {
//     _paymentController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Razorpay Payment')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             _paymentController.openCheckout(100.0); // ₹100 payment
//           },
//           child: const Text("Pay ₹100"),
//         ),
//       ),
//     );
//   }
// }
