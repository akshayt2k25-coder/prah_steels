import 'package:flutter/material.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/model/model_dsm_sesales_summary.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/core/constants/api_urls.dart';
import 'package:prabhusteels/core/utils/api_base_helper.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/model/model_dsm_selead_summary.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/target_model.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/model/model_dsm_seorder_summary.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_summary.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/model/model_dsm_sesales_summary_for_individual.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/model/model_dsm_selead_summary_for_individual.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/model_sales_target_&_acheivement.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/model/model_dsm_seorder_summary_for_individual.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_for_individual.dart';

class DsmRepository {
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

  Future<Modeldsmsalessummary> getDsmsalessummaryReport(
      {required String month,
      required String year,
      required String productId}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.salesReportApi}?month=$month&year=$year&product_id=$productId",
          headers: {});
      debugPrint("Response : $response");
      Modeldsmsalessummary data =
          Modeldsmsalessummary.fromJson(response["data"]);

      return data;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modeldsmsalessummaryforindividual> getSeReportSalesExecutive(
      {required selectedId,
      required String month,
      required String year,
      required String productid}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.salesReportSalesExecutiveApi}/$selectedId/sales-report?month=$month&year=$year&product_id=$productid",
          headers: {});
      debugPrint("Response : $response");
      Modeldsmsalessummaryforindividual data =
          Modeldsmsalessummaryforindividual.fromJson(response["data"]);

      return data;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modeldsmseleadreportforindividual> getLeadIndividual(
      {required String month,
      required String year,
      required selectedId}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.salesReportSalesExecutiveApi}/$selectedId/lead-report?month=$month&year=$year",
          headers: {});
      debugPrint("Response : $response");
      Modeldsmseleadreportforindividual data =
          Modeldsmseleadreportforindividual.fromJson(response["data"]);

      return data;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modeldsmseorderreport> Dsmseordersummaryreport(
      {required String month, required String year, String? productId}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.orderreport}?month=$month&year=$year&product_id=$productId",
          headers: {});
      debugPrint("Response : $response");
      Modeldsmseorderreport model =
          Modeldsmseorderreport.fromJson(response["data"]);

      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modeldsmseorderreportforindividual>
      dsmseordersummaryforindividualscreen(
          {required String month,
          required String year,
          required String producId,
          required selectedId}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.orderreportdetailedforindividual}/$selectedId/order-report?month=$month&year=$year&product_id=$producId",
          headers: {});
      debugPrint("Response : $response");
      Modeldsmseorderreportforindividual model =
          Modeldsmseorderreportforindividual.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("Error : $e");

      rethrow;
    }
  }

  //"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""lead report"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

  Future<Modeldsmseleadreport> Dsmseleadsummaryreport(
      {required String month,
      required String year,
      required String productid}) async {
    try {
      Modeldsmseleadreport model;
      final response = await _api.get(
          "${ApiConstants.leadReportdetailedforindividual}?month=$month&year=$year&product_id=$productid",
          headers: {});
      debugPrint("Response : $response");
      if(response["success"]){
         model =
          Modeldsmseleadreport.fromJson(response["data"]);
      }else{
            model =
          Modeldsmseleadreport();
      }
      

      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modeldsmseorderreportforindividual>
      dsmseleadsummaryforindividualscreen(String id) async {
    try {
      final response =
          await _api.get("${ApiConstants.dealerOrderDetails}$id", headers: {});
      debugPrint("Response : $response");
      Modeldsmseorderreportforindividual model =
          Modeldsmseorderreportforindividual.fromJson(response["data"]);

      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modeldsmseactivityreport> Dsmseactivitysummaryreport(
      {required String month, required String year, required String productId}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.activityreport}?month=$month&year=$year&product_id=$productId",
          headers: {});
      debugPrint("Response : $response");
      Modeldsmseactivityreport model =
          Modeldsmseactivityreport.fromJson(response["data"]);

      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modeldsmseactivityreportforindividual>
      dsmseactivitysummaryforindividualscreen(
          {required String month,
          required String year,
          required String productId,
          required selectedId}) async {
    try {
      final response = await _api.get(
          "${ApiConstants.activityreportdetailedforindividual}$selectedId/activity-report?month=$month&year=$year&product_id=$productId",
          headers: {});
      debugPrint("Response : $response");
      Modeldsmseactivityreportforindividual model =
          Modeldsmseactivityreportforindividual.fromJson(response["data"]);

      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<EmployeeModel>> searchEmployeeByName(
      {required String typeId, required String name,required String productId}) async {
    List<EmployeeModel> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.routereportemployee}?employee_type_id=$typeId&product_id=$productId&search_key=$name",
          headers: {});
      debugPrint("Response : $response");
      for (var element in (response["data"] as List)) {
        dataList.add(EmployeeModel.fromJson(element));
      }

      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<TargetModel> getTargetReport({
    required String month,
    required String year,
    required int id,
    required String productid,
  }) async {
    final endpoint = ApiConstants.targetApi;
    debugPrint("Url : $endpoint");
    final Map<String, dynamic> body = {
      "employee_id": id,
      "month": month,
      "year": year,
      "product_id": productid,
    };
    try {
      final response = await _api.post(
        endpoint,
        headers: {},
        body: body,
      );
      debugPrint("Response : $response");

      if (response == null || response["data"] == null) {
        throw ApiException("Invalid response from server", statusCode: 500);
      }
      return TargetModel.fromJson(response["data"]);
    } catch (e, stacktrace) {
      debugPrint("Error in getTargetReport: $e\n$stacktrace");
      if (e is ApiException) {
        rethrow;
      } else {
        throw ApiException("Failed to fetch target report: $e");
      }
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException ($statusCode): $message';
}


  // Future<TargetModel> getTargetReport(
  //     {required String month, required String year, required int id}) async {
  //   try {
  //     final response = await _api.post(ApiConstants.targetApi,
  //         headers: {}, body: {"employee_id": id, "month": month, "year": year});
  //     TargetModel data = TargetModel.fromJson(response["data"]);
  //     return data;
  //   } catch (e) {
  //     debugPrint("the error $e");
  //     rethrow;
  //   }
  // }

//   Future<List<EmployeeModel>> searchEmployeeByName({
//   required String typeId,
//   required String name,
// }) async {
//   final String endpoint =
//       "${ApiConstants.routereportemployee}?employee_type_id=$typeId&search_key=$name";
//   try {
//     final response = await _api.get(
//       endpoint,
//       headers: {
//         'Content-Type': 'application/json',
//       },
//     );
//     final data = response["data"];
//     if (data == null || data is! List) {
//       throw ApiException("Unexpected response format", statusCode: 500);
//     }
//     return data.map<EmployeeModel>((item) => EmployeeModel.fromJson(item)).toList();
//   } catch (e, stacktrace) {
//     debugPrint("Error in searchEmployeeByName: $e\n$stacktrace");
//     if (e is ApiException) {
//       rethrow;
//     } else {
//       throw ApiException("Failed to search employee: $e");
//     }
//   }
// }


