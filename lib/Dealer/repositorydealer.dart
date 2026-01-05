import 'package:flutter/widgets.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/model_support.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/target_model.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_download_invoice.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/core/constants/api_urls.dart';
import 'package:prabhusteels/Core/utils/api_base_helper.dart';
import 'package:prabhusteels/core/utils/respose_utils.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/model_ledger.dart';
import 'package:prabhusteels/Dealer/feature/profile/model/dealer_profile_model.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes.dart';
import 'package:prabhusteels/Dealer/feature/all_order/model/model_dealer_all_order_list.dart';
import 'package:prabhusteels/Dealer/feature/Home_screen/model/monthly_transaction_model.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/model/payment_history_list_model.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/model/payment_history_view_model.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_detailed_view.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_request.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_status.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/model/model_credit_notes_download.dart';
import 'package:prabhusteels/Dealer/feature/all_order/model/model_dealer_all_order_detailed_screen.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/model/model_dealer_outstanding_payment.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/model/model_dealer_order_request_detailed_view.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/model/model_dealer_outstanding_detailed_view.dart';

class DealerRepository {
  final ApiBaseHelper _api = ApiBaseHelper();

  Future<List<ProductModel>> getProducts() async {
    List<ProductModel> dataLIst = [];

    final response = await _api.get(ApiConstants.products, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ProductModel.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  /// 🧾 Fetch all dealer orders
  Future<List<Modeldealerallorderlist>> getDealerAllOrder(
      {String? productId}) async {
    try {
      final response = await _api
          .post("${ApiConstants.orderList}?product_id=$productId", headers: {});
      final data = response["data"];

      if (data is List) {
        return data.map((e) => Modeldealerallorderlist.fromJson(e)).toList();
      } else {
        debugPrint("Invalid response format in getDealerAllOrder");
        return [];
      }
    } catch (e) {
      debugPrint("Error in getDealerAllOrder → $e");
      rethrow;
    }
  }

  /// 📦 View detailed order information
  Future<Modeldealerallorderdetailedscreen> getDealerAllOrderDetails(
      String id) async {
    try {
      final response = await _api
          .get("${ApiConstants.dealerappviewoderlist}$id", headers: {});
      final data = response["data"];

      if (data != null) {
        return Modeldealerallorderdetailedscreen.fromJson(data);
      } else {
        throw Exception("No order details found for ID $id");
      }
    } catch (e) {
      debugPrint("Error in getDealerOrderDetails → $e");
      rethrow;
    }
  }

  /// 💰 Fetch outstanding payment list
  Future<List<Modeldealeroutstandingpayment>> getDealerOutstandingPayments(
      {String? searchkey, String? productId}) async {
    try {
      final response = await _api.post(
        "${ApiConstants.dealeroutstandingpaymentlist}product_id=${productId}",
      );
      final data = response["data"];

      if (data is List) {
        return data
            .map((e) => Modeldealeroutstandingpayment.fromJson(e))
            .toList();
      } else {
        debugPrint("Invalid response format in getDealerOutstandingPayments");
        return [];
      }
    } catch (e) {
      debugPrint("Error in getDealerOutstandingPayments → $e");
      rethrow;
    }
  }

  /// 📋 View outstanding payment detailed info
  Future<Modeldealeroutstandingpaymentdetailedview>
      getOutstandingPaymentDetails(String id) async {
    try {
      final response = await _api.get(
          "${ApiConstants.dealeroutstandingpaymentdetails}$id",
          headers: {});
      final data = response["data"];

      if (data != null) {
        return Modeldealeroutstandingpaymentdetailedview.fromJson(data);
      } else {
        throw Exception("No outstanding payment details found for ID $id");
      }
    } catch (e) {
      debugPrint("Error in getOutstandingPaymentDetails → $e");
      rethrow;
    }
  }

  /// 👤 Fetch dealer profile/user details
  Future<DoubleResponse> getDealerUser() async {
    try {
      final response = await _api.get(ApiConstants.profileApi, headers: {});
      final statusCode = response['statusCode'];
      final data = response["data"];

      if (statusCode == 200 && data != null) {
        return DoubleResponse(true, DealerUserModel.fromJson(data));
      } else {
        final message = response['message'] ?? 'Failed to fetch profile';
        return DoubleResponse(false, message);
      }
    } catch (e) {
      debugPrint("Error in getDealerUser → $e");
      rethrow;
    }
  }

  /// 📊 Fetch monthly transaction report
  Future<MonthlyTransactionModel> getMonthlyTransactionReport({
    required String month,
    required String productId,
    required String year,
  }) async {
    try {
      final response = await _api.post(
        ApiConstants.monthlyTransactionApi,
        headers: {},
        body: {"month": month, "year": year, "product_id": productId},
      );

      final data = response["data"];
      if (data != null) {
        return MonthlyTransactionModel.fromJson(data);
      } else {
        throw Exception("No monthly transaction data available");
      }
    } catch (e) {
      debugPrint("Error in getMonthlyTransactionReport → $e");
      rethrow;
    }
  }

  /// 📊 Fetch target report
  Future<ModelTarget> getTargetReport({
    required String month,
    required String productId,
    required String year,
  }) async {
    try {
      final response = await _api.post(
        ApiConstants.dealertarget,
        headers: {},
        body: {"month": month, "year": year, "product_id": productId},
      );

      final data = response["data"];
      if (data != null) {
        return ModelTarget.fromJson(data);
      } else {
        throw Exception("No target data available");
      }
    } catch (e) {
      debugPrint("Error in getTargetReport → $e");
      rethrow;
    }
  }

  /// 🧾 Get Dealer Order List
  Future<List<ModelAsodealerorderlist>> getDealerOrderRequestList(
      String productId) async {
    try {
      final response = await _api.post(
          "${ApiConstants.dealerRequestorderlist}?productId=$productId",
          body: {"product_id": productId},
          headers: {});
      debugPrint("📘 Dealer Order List Response: $response");

      final List<dynamic>? data = response["data"];
      if (data == null || data.isEmpty) return [];

      return data.map((e) => ModelAsodealerorderlist.fromJson(e)).toList();
    } catch (e, stackTrace) {
      debugPrint("❌ getDealerOrderList Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  /// 🔍 Get Dealer Order Detail
  Future<Modeldealerapporderrequestdetailedview> getDealerOrderRequestDetail(
      String id) async {
    try {
      final response = await _api
          .get("${ApiConstants.dealrerStatusUpdateApi}$id", headers: {});
      debugPrint("📘 Dealer Order Detail Response: $response");

      if (response["data"] == null) {
        throw Exception("Dealer order detail data not found");
      }

      return Modeldealerapporderrequestdetailedview.fromJson(response["data"]);
    } catch (e, stackTrace) {
      debugPrint("❌ getDealerOrderDetail Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  /// 🔁 Update Dealer Order Status
  Future<DoubleResponse> updateDealerOrderStatus({
    required String id,
    required String status,
    required String reason,
  }) async {
    try {
      debugPrint("📤 Updating Dealer Order Status for ID: $id");
      final response = await _api.post(
        "${ApiConstants.dealrerStatusUpdateApi}$id",
        headers: {},
        body: {
          "status": status,
          "reason_for_rejection": reason,
        },
      );

      debugPrint("📘 Dealer Order Status Update Response: $response");

      if (response["success"] == true) {
        final model =
            ModelAsodealerorderrequestacceptreject.fromJson(response["data"]);
        return DoubleResponse(true, model);
      } else {
        return DoubleResponse(false, response["message"] ?? "Unknown error");
      }
    } catch (e, stackTrace) {
      debugPrint("❌ updateDealerOrderStatus Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  /// 💳 Get Credit Notes
  Future<List<Modeldealercreatenote>> getCreditNotes(String producId) async {
    try {
      final response = await _api.get(
          "${ApiConstants.creditnotelist}?product_id=$producId",
          headers: {});
      debugPrint("📘 Credit Note List Response: $response");

      final List<dynamic>? data = response["data"];
      if (data == null || data.isEmpty) return [];

      return data.map((e) => Modeldealercreatenote.fromJson(e)).toList();
    } catch (e, stackTrace) {
      debugPrint("❌ getCreditNotes Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  /// 🔍 Get Dealer Credit Note Detail
  Future<Modeldealercreatenotedetailedview> getDealerCreditNoteDetail(
      String id) async {
    try {
      final response = await _api
          .get("${ApiConstants.creditnotedetailedview}$id", headers: {});
      debugPrint("📘 Dealer Credit Note Detail Response: $response");

      if (response["data"] == null) {
        throw Exception("Credit note detail data not found");
      }

      return Modeldealercreatenotedetailedview.fromJson(response["data"]);
    } catch (e, stackTrace) {
      debugPrint("❌ getDealerCreditNoteDetail Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  /// 📄 Download Dealer Credit Note
  Future<ModelCreditnotedownload> downloadDealerCreditNote({
    required String creditNoteNo,
    required String date,
  }) async {
    try {
      final response = await _api.post(
        ApiConstants.DownloadViewcreditnote,
        headers: {},
        body: {
          "credit_note_no": creditNoteNo,
          "date": date,
        },
      );

      debugPrint("📘 Download Credit Note Response: $response");

      if (response["data"] == null) {
        throw Exception("No data found in credit note response");
      }

      return ModelCreditnotedownload.fromJson(response["data"]);
    } catch (e, stackTrace) {
      debugPrint("❌ Download Credit Note Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  Future<GstInvoiceModel> downloadInvoice({
    required String creditNoteNo,
    required String date,
  }) async {
    try {
      final response = await _api.post(
        ApiConstants.Invoicelayout,
        headers: {},
        body: {
          "invoice_number": creditNoteNo,
          "invoice_date": date,
        },
      );

      debugPrint("📘 Download Credit Note Response: $response");

      if (response["data"] == null) {
        throw Exception("No data found in credit note response");
      }

      return GstInvoiceModel.fromJson(response["data"]);
    } catch (e, stackTrace) {
      debugPrint("❌ Download Credit Note Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  /// 💳 Get Payment History List
  Future<List<PaymentHistoryListModel>> getPaymentHistory(
      {required String productId}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.paymentHistoryList}?product_id=$productId",
          headers: {});

      debugPrint("📘 Payment History Response: $response");

      final List<dynamic>? data = response["data"];
      if (data == null || data.isEmpty) {
        return [];
      }

      return data.map((e) => PaymentHistoryListModel.fromJson(e)).toList();
    } catch (e, stackTrace) {
      debugPrint("❌ Payment History Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  /// 🔍 View Payment Order List
  Future<ModelPaymentHistorydetailedview> viewPaymentOrderList(
      String id, String productId) async {
    try {
      final response = await _api.get(
        "${ApiConstants.viewpaymentHistory}$id?product_id=$productId",
        headers: {},
      );

      debugPrint("📘 Payment Order Detail Response: $response");

      if (response["data"] == null) {
        throw Exception("No data found in payment order detail response");
      }

      return ModelPaymentHistorydetailedview.fromJson(response["data"]);
    } catch (e, stackTrace) {
      debugPrint("❌ Payment Order Detail Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  Future<ModelLedger> getLedger({
    required String productCode,
    required String fromDate,
    required String toDate,
  }) async {
    try {
      final response = await _api.post(
        ApiConstants.ledger,
        headers: {},
        body: {
          "from_date": fromDate,
          "to_date": toDate,
          "product_id": productCode
        },
      );

      debugPrint("📘 Ledger API Response: $response");

      if (response["data"] == null) {
        throw Exception("Ledger data not found in response");
      }

      return ModelLedger.fromJson(response["data"]);
    } catch (e, stackTrace) {
      debugPrint("❌ Ledger API Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  Future<ModelSupport> getSupport() async {
    try {
      final response = await _api.get(
        ApiConstants.support,
        headers: {},
      );

      debugPrint("📘 Support API Response: $response");

      if (response["data"] == null) {
        throw Exception("Support data not found in response");
      }

      return ModelSupport.fromJson(response["data"]);
    } catch (e, stackTrace) {
      debugPrint("❌ Support API Error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }
}
