import 'package:flutter/material.dart';
import 'package:prabhusteels/core/utils/respose_utils.dart';
import 'package:prabhusteels/Core/constants/api_urls.dart';
import 'package:prabhusteels/Core/utils/api_base_helper.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_region.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_target.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalcreditnote.dart';
import 'package:prabhusteels/Sm/features/sales_target_&_acheivement/model/target_model.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalsalesquantity.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalstockinsight.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_customerperformance.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_filterleadsummary.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_totalsalesperformance.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports_employee.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/model/model_dealer_order_status.dart';
import 'package:prabhusteels/Sm/features/route_reports/model/model_route_reports_detailedscreen.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_outstandingpaymentcollection.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/model/model_manage_order_approvals.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/model_highestandlowest_sellingproduct.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalsalesquantity.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/model/model_manage_order_approvals_detailed.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalleadgenerated.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_dealervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_influencervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetashiyana.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetinfluencervisit.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetproduct.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_targetuniqueleads.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalcollectionaganistoutstandingpayment.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totalcreditnotes.dart';
import 'package:prabhusteels/Sm/features/sales_overview/model/export_model/model_excelexport_totaloutstandingpayment.dart';

class SmRepository {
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

  Future<Modelroutereportemplyee> getrouteReportsemployee(
      {required String id, required String searchkey}) async {
    final response = await _api.get(
        "${ApiConstants.routereportemployee}?employee_type_id=$id&search_key=$searchkey",
        headers: {});
    debugPrint("the response $response");
    try {
      Modelroutereportemplyee data =
          Modelroutereportemplyee.fromJson(response["data"]);
      return data;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<Modelsmroutereport>> getrouteReports(
      {required String id,
      required String month,
      required String year,
      required String productId}) async {
    List<Modelsmroutereport> dataLIst = [];
    try {
      final response = await _api.get(
          "${ApiConstants.routereport}?employee_id=$id&month=$month&year=$year&product_id=$productId",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataLIst.add(Modelsmroutereport.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modelsmroutereportdetails> getrouteReportsdetails(
      {required String id}) async {
    final response =
        await _api.get("${ApiConstants.routereportdetails}$id", headers: {});
    debugPrint("the response $response");
    try {
      Modelsmroutereportdetails data =
          Modelsmroutereportdetails.fromJson(response["data"]);
      return data;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<Modelmanageorderapprovalslist>> getmanageorderapprovals(
      {required String productId}) async {
    List<Modelmanageorderapprovalslist> dataLIst = [];
    try {
      final response = await _api
          .post(ApiConstants.manageorderapprovals, headers: {}, body: {
        "product_id": productId,
      });
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataLIst.add(Modelmanageorderapprovalslist.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<Modelmanageorderapprovaldetailedview> viewmanageorderapprovalsdetailed(
      String id) async {
    try {
      final response = await _api.get(
          "${ApiConstants.manageorderapprovalsdetailedview}$id",
          headers: {});
      debugPrint("the response $response");
      Modelmanageorderapprovaldetailedview model =
          Modelmanageorderapprovaldetailedview.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<DoubleResponse> manageorderstatusupdate(
      {required String id,
      required String status,
      required String reason}) async {
    try {
      final response = await _api.post(
        "${ApiConstants.manageorderStatusUpdateApi}$id",
        body: {
          "status": status,
          "reason_for_rejection": reason,
        },
        headers: {},
      );
      debugPrint("the response $response");
      if (response['success'] == true) {
        ModelAsodealerorderrequestacceptreject model =
            ModelAsodealerorderrequestacceptreject.fromJson(response["data"]);
        return DoubleResponse(true, model);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewSalesandleadsummary>
      Salesoverview_salesandleadsummary(
          {required String month,
          required String year,
          required String productId}) async {
    try {
      final response = await _api.post(
          "${ApiConstants.salesoverview_salesandleadsummary}",
          body: {"month": month, "year": year, "product_id": productId},
          headers: {});
      debugPrint("the response $response");
      ModelsalesoverviewSalesandleadsummary model =
          ModelsalesoverviewSalesandleadsummary.fromJson(response["data"]);

      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewFiltersalesandleadsummary>
      Salesoverview_salesandleadsummary_filter({
    required String month,
    required String year,
    required String leadtype,
    required String productId,
    required String customertype,
  }) async {
    try {
      final response = await _api.post(
          "${ApiConstants.salesoverview_filtersalesandleadsummary}",
          body: {
            "month": month,
            "year": year,
            "product_id": productId,
            "lead_status": leadtype,
            "customer_type": customertype
          },
          headers: {});
      debugPrint("the response $response");
      ModelsalesoverviewFiltersalesandleadsummary model =
          ModelsalesoverviewFiltersalesandleadsummary.fromJson(
              response["data"]);
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTotalsalesquantity>>
      ExcelExport_totalsalesquantity({
    required String month,
    required String year,
  }) async {
    List<ModelExcelexportTotalsalesquantity> dataLIst = [];
    try {
      final response = await _api.get(
          "${ApiConstants.excelexport_totalsalesquantity}month=$month&year=$year",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelExcelexportTotalsalesquantity.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTotalleadgenerated>>
      ExcelExport_totalleadgenerated({
    required String month,
    required String year,
    required String productId,
  }) async {
    List<ModelExcelexportTotalleadgenerated> dataLIst = [];
    try {
      final response = await _api.get(
          "${ApiConstants.excelexport_totalleadgenerated}month=$month&year=$year&product_id=$productId",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelExcelexportTotalleadgenerated.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewOutstandingpaymentcollection>
      Salesoverview_outstandingpayment(String productId) async {
    try {
      final response = await _api.post(
          "${ApiConstants.salesoverview_outstandingpayment}?product_id=$productId",
          body: {},
          headers: {});
      debugPrint("the response $response");
      ModelsalesoverviewOutstandingpaymentcollection model =
          ModelsalesoverviewOutstandingpaymentcollection.fromJson(
              response["data"]);

      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewTarget> Salesoverview_target(
      {required String month,
      required String year,
      required String productId,
      required int employeeetypeid}) async {
    try {
      final response = await _api
          .post("${ApiConstants.salesoverview_targetacheivement}", body: {
        "month": month,
        "year": year,
        "product_id": productId,
        "employee_type_id": employeeetypeid
      }, headers: {});
      debugPrint("the response $response");
      ModelsalesoverviewTarget model =
          ModelsalesoverviewTarget.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelsalesoverviewTotalstockinsight>> Salesoverview_stockinsight(
      String productId) async {
    List<ModelsalesoverviewTotalstockinsight> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_totalstockinsight}?product_id=$productId",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataList.add(ModelsalesoverviewTotalstockinsight.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewTarget> Salesoverview_dealerandinfluencer({
    required String month,
    required String year,
    required String productId,
  }) async {
    try {
      final response = await _api
          .post("${ApiConstants.salesoverview_targetacheivement}", body: {
        "month": month,
        "year": year,
        "product_id": productId,
      }, headers: {});
      debugPrint("the response $response");
      ModelsalesoverviewTarget model =
          ModelsalesoverviewTarget.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewTotalcreditnote> Salesoverview_totalcreditnote(
      {required String month,
      required String year,
      required String productId}) async {
    try {
      final response = await _api.post(
          "${ApiConstants.salesoverview_totalcreditnote}",
          body: {"month": month, "year": year, "product_id": productId},
          headers: {});
      debugPrint("the response $response");
      ModelsalesoverviewTotalcreditnote model =
          ModelsalesoverviewTotalcreditnote.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelsalesoverviewRegion>> Salesoverview_region() async {
    List<ModelsalesoverviewRegion> dataList = [];
    try {
      final response =
          await _api.get("${ApiConstants.salesoverview_region}", headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataList.add(ModelsalesoverviewRegion.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelsalesoverviewTotalsalesperfomace>>
      Salesoverview_totalsalesperformance(
          {required String month,
          required String year,
          required int region,
          required String productId,
          required int employeetypeid}) async {
    List<ModelsalesoverviewTotalsalesperfomace> dataList = [];
    try {
      final response = await _api
          .post("${ApiConstants.salesoverview_totalsalesperfomace}", body: {
        "month": month,
        "year": year,
        "product_id": productId,
        "region_id": region,
        "employee_type_id": employeetypeid
      }, headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataList.add(ModelsalesoverviewTotalsalesperfomace.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewHighestandlowestsellingitems>
      Salesoverview_highestandlowest_sellingproduct(
          {required String month,
          required String productId,
          required String year}) async {
    try {
      final response = await _api.post(
          "${ApiConstants.salesoverview_highestandlowest_sellingproduct}",
          body: {"month": month, "year": year, "product_id": productId},
          headers: {});
      debugPrint("the response $response");
      ModelsalesoverviewHighestandlowestsellingitems model =
          ModelsalesoverviewHighestandlowestsellingitems.fromJson(
              response["data"]);
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewCustomerperformance>
      Salesoverview_customerperformance(
          {required String month,
          required String year,
          required String productId}) async {
    var model;
    try {
      final response = await _api.post(
          "${ApiConstants.salesoverview_customerperfomace}",
          body: {"month": month, "year": year, "product_id": productId},
          headers: {});
      debugPrint("the response $response");
      if (response["data"] == null) {
        model = ModelsalesoverviewCustomerperformance();
      } else {
        model =
            ModelsalesoverviewCustomerperformance.fromJson(response["data"]);
      }
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTotalOutstandingPayment>>
      Salesoverview_totaloutstanding_pdf(String productid) async {
    List<ModelExcelexportTotalOutstandingPayment> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_totaloutstandingpayment}?product_id=$productid",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportTotalOutstandingPayment.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTotalCollectionAgainstOutstandingPayments>>
      Salesoverview_totalcollectionagainstoutstandingpayment_pdf(
          String productid) async {
    List<ModelExcelexportTotalCollectionAgainstOutstandingPayments> dataList =
        [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_totalcollectionaganistoutstandingpayment}?product_id=$productid",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataList.add(
            ModelExcelexportTotalCollectionAgainstOutstandingPayments.fromJson(
                element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTargetUniqueLeads>>
      Salesoverview_TargetandAcheivement_Uniqueleads_Pdf(
          String productId) async {
    List<ModelExcelexportTargetUniqueLeads> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_targetacheivement_uniqueleads}?product_id=$productId",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportTargetUniqueLeads.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTargetInfluencervisit>>
      Salesoverview_TargetandAcheivement_InfluencerVisit_Pdf(
          String productId) async {
    List<ModelExcelexportTargetInfluencervisit> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_targetacheivement_influencervisit}?product_id=$productId",
          headers: {});

      debugPrint("the response $response");

      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportTargetInfluencervisit.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTargetAshiyanaa>>
      Salesoverview_TargetandAcheivement_Ashiyana_Pdf(String productId) async {
    List<ModelExcelexportTargetAshiyanaa> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_targetacheivement_ashiyana}?product_id=$productId",
          headers: {});

      debugPrint("the response $response");

      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportTargetAshiyanaa.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTargetProducts>>
      Salesoverview_TargetandAcheivement_Product_Pdf(String productId) async {
    List<ModelExcelexportTargetProducts> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_targetacheivement_product}?product_id=$productId",
          headers: {});
      debugPrint("the response $response");
      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportTargetProducts.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<ModelsalesoverviewCustomerperformance> Salesoverview_Dealer_Visit_Pdf(
      {required String month, required String year}) async {
    var model;
    try {
      final response = await _api.post(
          "${ApiConstants.salesoverview_customerperfomace}",
          body: {"month": month, "year": year},
          headers: {});
      debugPrint("the response $response");
      if (response["data"] == null) {
        model = ModelsalesoverviewCustomerperformance();
      } else {
        model =
            ModelsalesoverviewCustomerperformance.fromJson(response["data"]);
      }
      return model;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportDealervisit>> Salesoverview_DealerVisit_Pdf(
      String productId) async {
    List<ModelExcelexportDealervisit> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_dealervisit}?product_id=$productId",
          headers: {});

      debugPrint("the response $response");

      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportDealervisit.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportInfluencervisit>>
      Salesoverview_InfluencerVisit_Pdf(String productId) async {
    List<ModelExcelexportInfluencervisit> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_influencervisit}?product_id=$productId",
          headers: {});

      debugPrint("the response $response");

      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportInfluencervisit.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<List<ModelExcelexportTotalCreditNotes>>
      Salesoverview_Total_Credit_Note_Amount_Pdf(String productid) async {
    List<ModelExcelexportTotalCreditNotes> dataList = [];
    try {
      final response = await _api.get(
          "${ApiConstants.salesoverview_excelexport_totalcreditnotes}?product_id=$productid",
          headers: {});

      debugPrint("the response $response");

      for (var element in (response["data"] as List)) {
        dataList.add(ModelExcelexportTotalCreditNotes.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error : $e");
      rethrow;
    }
  }

  Future<TargetModel> getSalesTargetReport({
    required String month,
    required String year,
    required int id,
    required String productcode
  }) async {
    final endpoint = ApiConstants.targetApi;
    debugPrint("Url : $endpoint");
    final Map<String, dynamic> body = {
      "employee_id": id,
      "month": month,
      "year": year,
      "product_code":productcode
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
      debugPrint("Error in getSalesTargetReport: $e\n$stacktrace");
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

