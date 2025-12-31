import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/api_urls.dart';
import 'package:prabhusteels/core/utils/api_base_helper.dart';
import 'package:prabhusteels/core/utils/respose_utils.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Aso/features/stock_insight/model/model_stock.dart';
import 'package:prabhusteels/Aso/features/stock_insight/model/model_stockinsight_view.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_status.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_request.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment_dealer.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_detailedscreen.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment_addcommitment.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment_detailedscreen.dart';

class AsoRepository {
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

  final ApiBaseHelper _api = ApiBaseHelper();
  Future<List<ModelAsodealerorderlist>> getDealerorderlist(String productId) async {
    List<ModelAsodealerorderlist> dataLIst = [];
    try {
      final response =
          await _api.get("${ApiConstants.dealerorderlist}?product_id=$productId", headers: {});

      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelAsodealerorderlist.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<ModelAsodealerorderrequestdetailedview> Dealerorderdetail(
      String id) async {
    try {
      final response =
          await _api.get("${ApiConstants.dealerOrderDetails}$id", headers: {});
      debugPrint("the response$response");
      ModelAsodealerorderrequestdetailedview model =
          ModelAsodealerorderrequestdetailedview.fromJson(response["data"]);
      return model;
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<DoubleResponse> Sendforapprovals(String id) async {
    try {
      final response =
          await _api.post("${ApiConstants.sendforapprovals}$id", headers: {});
      if (response['success'] == true) {
        return DoubleResponse(true, response["message"]);
      } else {
        return DoubleResponse(false, response["message"]);
      }
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<DoubleResponse> Dealerorderstatusupdate(
      {required String id,
      required String status,
      required String reason}) async {
    try {
      debugPrint("the response");
      final response = await _api.post(
        "${ApiConstants.dealerOrderstausupdate}$id",
        body: {
          "status": status,
          "reason_for_rejection": reason,
        },
        headers: {},
      );
      debugPrint("the response$response");
      if (response['success'] == true) {
        ModelAsodealerorderrequestacceptreject model =
            ModelAsodealerorderrequestacceptreject.fromJson(response["data"]);
        return DoubleResponse(true, model);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<List<ModelAsooutstandingpayment>> getoutstandingpayment(
      {String? searchkey, String? productId}) async {
    List<ModelAsooutstandingpayment> dataLIst = [];
    try {
      final response = searchkey == "null"
          ? await _api.get(
              "${ApiConstants.outstandingpaymentlist}product/${productId}",
              headers: {})
          : await _api.get(
              "${ApiConstants.outstandingpaymentlist}search?search=$searchkey&product_id=${productId}");
      debugPrint("Response: $response");

      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelAsooutstandingpayment.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<Modeloutstandingpaymentdealer>> getoutstandingpaymentdealerlist(
      String dealerid, String productid,
      {String? searchkey}) async {
    List<Modeloutstandingpaymentdealer> dataLIst = [];
    try {
      final response = searchkey == "null"
          ? await _api.get(
              "${ApiConstants.outstandingpaymentlist}dealer/$dealerid?product_id=${productid}",
              headers: {})
          : await _api.get(
              "${ApiConstants.outstandingpaymentlist}search-by-invoice?invoice_number=$searchkey&dealer_id=$dealerid&product_id=${productid}");

      for (var element in (response["data"] as List)) {
        dataLIst.add(Modeloutstandingpaymentdealer.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<ModelAsooutstandingpaymentdeatiledscreen>
      viewoutstandingpaymentdetailedscreen(String id) async {
    try {
      final response = await _api.get(
          "${ApiConstants.outstandingpaymentdetailedscreen}$id",
          headers: {});
      debugPrint("the response$response");
      ModelAsooutstandingpaymentdeatiledscreen model =
          ModelAsooutstandingpaymentdeatiledscreen.fromJson(response["data"]);
      return model;
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<DoubleResponse> outstandingpaymentAddcommitement(
      {required String id, required List<Commitment> commitMentList}) async {
    try {
      List<Map<String, dynamic>> commitmentsJson =
          commitMentList.map((commitment) => commitment.toJson()).toList();

      final response = await _api.post(
          "${ApiConstants.outstandingpaymentaddcommitement}$id/add-commitment-new",
          body: {
            "commitments": commitMentList.map((e) => e.toJson()).toList(),
          },
          headers: {});
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<List<ModelStock>> getstockinsight({
    required String productname,
    required String searchkey,
  }) async {
    List<ModelStock> dataLIst = [];
    try {
      final response = await _api.post(ApiConstants.stock, headers: {}, body: {
        "product_item": productname,
        "search_key": searchkey,
      });

      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelStock.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }

  Future<ModelAsostockinsightdetailedscreen> viewstockinsightdetailedscreen(
      String id) async {
    try {
      final response =
          await _api.get("${ApiConstants.stockViewApi}$id", headers: {});
      debugPrint("the response$response");
      ModelAsostockinsightdetailedscreen model =
          ModelAsostockinsightdetailedscreen.fromJson(response["data"]);
      return model;
    } catch (e) {
      if (e is Map && e["message"] != null) {
        throw e["message"];
      }
      rethrow;
    }
  }
}
