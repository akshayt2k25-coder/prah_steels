
// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';

// class PaymentController {
//   late Razorpay _razorpay;

//   void initRazorpay() {
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//   }

//   void dispose() {
//     _razorpay.clear(); // very important to prevent memory leaks
//   }

//   void openCheckout(double amount) {
//     var options = {
//       'key': 'rzp_test_XXXXXXXXXXXX', // 🔑 Replace with your Razorpay Key ID
//       'amount': (amount * 100).toInt(), // Razorpay works in paise
//       'name': 'Your Company Name',
//       'description': 'Payment for Order #12345',
//       'prefill': {
//         'contact': '9876543210',
//         'email': 'user@example.com',
//       },
//       'external': {
//         'wallets': ['paytm']
//       }
//     };

//     try {
//       _razorpay.open(options);
//     } catch (e) {
//       debugPrint('Error: $e');
//     }
//   }

//   void _handlePaymentSuccess(PaymentSuccessResponse response) {
//     debugPrint("✅ Payment Success: ${response.paymentId}");
//   }

//   void _handlePaymentError(PaymentFailureResponse response) {
//     debugPrint("❌ Payment Error: ${response.code} - ${response.message}");
//   }

//   void _handleExternalWallet(ExternalWalletResponse response) {
//     debugPrint("💳 External Wallet Selected: ${response.walletName}");
//   }
// }
