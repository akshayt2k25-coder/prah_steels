import 'dart:core';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/api_urls.dart';
import 'package:prabhusteels/core/utils/api_base_helper.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/utils/respose_utils.dart';
import 'package:prabhusteels/Se/feature/home/model/model_todaytrip.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_punchin.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_punchout.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_route.dart';
import 'package:prabhusteels/Se/feature/activity/model/activity_model.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/all_order/model/model_orderlist.dart';
import 'package:prabhusteels/Se/feature/all_order/model/model_vieworder.dart';
import 'package:prabhusteels/Se/feature/home/model/model_notifications.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_brand.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_vehicle.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_district.dart';
import 'package:prabhusteels/Se/feature/se_routes/model/modal_todayroutes.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_getattendance.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_ordertype.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_scheme.dart';
import 'package:prabhusteels/common_features/auth/model/login_response_model.dart';
import 'package:prabhusteels/Se/feature/activity/model/activity_read_model.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart'
    as order;
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_createlead.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_productprice.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_view_lead.dart';
import 'package:prabhusteels/Se/feature/se_routes/model/model_todayrouteschedule.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_typeofitem.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_addclaim.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_travelmethod.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_leadstatus.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_leadtype.dart';
import 'package:prabhusteels/Se/feature/profile/model/model_getattendancesummary.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_dealervisit_list.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_previewdealervisit.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_purposeofvisit.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_areasalesofficer.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_sfgrid_travel_claim.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_typeofinfluencer.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_Influencervisit_list.dart';
import 'package:prabhusteels/Se/feature/target_achievement/model/model_target_achievement.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_previewinfluencervisit.dart';
import 'package:prabhusteels/create_order/create_lead/model/model_createlead.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/attendence/model/model_leavedetails.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/attendence/model/model_updateclaim.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/model/model_leavetype.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/model/model_previousleave.dart';

class Repository {
  final ApiBaseHelper _api = ApiBaseHelper();
  Future<DoubleResponse> login(
      String employeeCode, String password, int userTypId) async {
    final response = await _api.post(
      ApiConstants.login,
      body: {
        "employee_code": employeeCode,
        "password": password,
      },
      headers: {},
    );
    if (response['statusCode'] == 200) {
      debugPrint("login: ${response["data"]}");
      return DoubleResponse(true, EmployeeResponse.fromJson(response["data"]));
    } else {
      return DoubleResponse(false, response['message']);
    }
  }

  // Future<DoubleResponse> login(String employeeCode, String password) async {
  //   final response = await _api.post(
  //     ApiConstants.login,
  //     body: {
  //       "employee_code": employeeCode,
  //       "password": password,
  //     },
  //     headers: {},
  //   );
  //   if (response['statusCode'] == 200) {
  //     debugPrint("login: ${response["data"]}");

  //     final role = response["role"]; // "Dealer" or "Employee"

  //     // store role somewhere globally or in preferences
  //     Variables.chooseType = role;

  //     return DoubleResponse(true, EmployeeResponse.fromJson(response["data"]));
  //   } else {
  //     return DoubleResponse(false, response['message']);
  //   }
  // }

  Future<DoubleResponse> reSetPassword(
      String currentPassword, String newPassword) async {
    final response = await _api.post(
      ApiConstants.restePasswordApi,
      body: {"current_password": currentPassword, "new_password": newPassword},
      headers: {},
    );
    if (response['statusCode'] == 200) {
      debugPrint("Response: $response");
      return DoubleResponse(true, response['message']);
    } else {
      return DoubleResponse(false, response['message']);
    }
  }

  Future<ModelNotification> getNotificationList() async {
    try {
      final response =
          await _api.get(ApiConstants.notificationList, headers: {});
      debugPrint("Response: $response");

      ModelNotification model = ModelNotification.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  // Future<dynamic> markAsReadApi(String id) async {
  //   final response = await _api.get("${ApiConstants.notificationList}/$id");
  //   debugPrint("Response: $response");

  //   return response;
  // }

  Future<DoubleResponse> upDateFcmToken({
    required String fcmken,
    required String type,
  }) async {
    try {
      final response = await _api.post(
        ApiConstants.fcmTokenUpdateApi,
        body: {"fcm_token": fcmken, "type": type},
        headers: {},
      );
      debugPrint("Response: $response");

      if (response['statusCode'] == 200) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> fileUpload({
    required List<String> file,
  }) async {
    try {
      final response = await _api.postMultipart(
        ApiConstants.fileUploadApi,
        body: {},
        key: "file",
        headers: {},
        files: file,
      );

      debugPrint("Upload API Raw Response: $response");

      bool success = response['success'] == true;

      // ✅ Print Upload status clearly
      debugPrint("File Upload Status: ${success ? "✅ Success" : "❌ Failed"}");

      if (success) {
        List<String> imageList =
            List<String>.from(response['data']["filePaths"]);
        debugPrint("Uploaded File Paths: $imageList");
        return DoubleResponse(true, imageList);
      } else {
        debugPrint("Upload Error Message: ${response['message']}");
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("🔥 Upload Exception: $e");
      return DoubleResponse(false, e.toString()); // return proper failure
    }
  }

  // Future<DoubleResponse> fileUpload({
  //   required List<String> file,
  // }) async {
  //   try {
  //     final response = await _api.postMultipart(
  //       ApiConstants.fileUploadApi,
  //       body: {},
  //       key: "file",
  //       headers: {},
  //       files: file,
  //     );
  //     debugPrint("the fileUpload response $response");
  //     if (response['success'] == true) {
  //       List<String> imageList =
  //           List<String>.from(response['data']["filePaths"]);
  //       return DoubleResponse(true, imageList);
  //     } else {
  //       return DoubleResponse(false, response['message']);
  //     }
  //   } catch (e) {
  //     debugPrint("the image error is Here$e");
  //     throw e;
  //   }
  // }

  Future<DoubleResponse> getUser() async {
    try {
      final response = await _api.get(
        ApiConstants.getUser,
        headers: {},
      );
      debugPrint("Response: $response");

      if (response['statusCode'] == 200) {
        debugPrint("response is here ${response["data"]}");
        return DoubleResponse(true, User.fromJson(response["data"]));
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<String>> getTypeofvisit() async {
    List<String> dataLIst = [];

    final response = await _api.get("${ApiConstants.typeofvisit}", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(element);
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<String>> getConstructiontype() async {
    List<String> dataLIst = [];

    final response =
        await _api.get("${ApiConstants.constructiontype}", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(element);
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<String>> getStageOfConstruction() async {
    List<String> dataLIst = [];

    final response =
        await _api.get("${ApiConstants.StageofConstruction}", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(element);
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<String>> getLeadScore() async {
    List<String> dataLIst = [];

    final response = await _api.get("${ApiConstants.leadScore}", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(element);
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<String>> getLeadSource() async {
    List<String> dataLIst = [];

    final response = await _api.get("${ApiConstants.LeadSource}", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(element);
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<String>> getLeadStatus() async {
    List<String> dataLIst = [];

    final response = await _api.get("${ApiConstants.LeadStatus}", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(element);
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<DealerModel>> getDealersList({String? searchkey}) async {
    List<DealerModel> dataLIst = [];

    final response = await _api.get(
        searchkey != null
            ? "${ApiConstants.dealers}?search_key=$searchkey"
            : ApiConstants.dealers,
        headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(DealerModel.fromJson(element));
      }

      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<ProductRateModel> getProductRate(
      String productId, String productType) async {
    final response = await _api.get(
      "${ApiConstants.productRate}$productId&product_type_id=productType",
      headers: {},
    );
    debugPrint("Response: $response");

    try {
      ProductRateModel data = ProductRateModel.fromJson(response["data"]);
      return data;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  // Future<QuantityModel> getTonagePiece(var quantity) async {
  //   final response = await _api.post(
  //     "${ApiConstants.calculateQuantityDetails}",
  //     body: {
  //       //  "quantity_type":quantityType,
  //       "quantity": quantity
  //     },
  //     headers: {},
  //   );
  //   debugPrint("Response: $response");

  //   try {
  //     QuantityModel data = QuantityModel.fromJson(response["data"]);
  //     return data;
  //   } catch (e) {
  //     debugPrint("the error is here $e");
  //     rethrow;
  //   }
  // }

  Future<List<ModelPaymentterms>> getPaymentterms() async {
    List<ModelPaymentterms> dataLIst = [];

    final response = await _api.get(ApiConstants.paymentTerms, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelPaymentterms.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelCreditdays>> getCreditdays() async {
    List<ModelCreditdays> dataLIst = [];

    final response = await _api.get(ApiConstants.creditdays, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelCreditdays.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelScheme>> getScheme(productid) async {
    List<ModelScheme> dataLIst = [];

    final response =
        await _api.get("${ApiConstants.scheme}$productid", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelScheme.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelDistrict>> getDistrict() async {
    List<ModelDistrict> dataLIst = [];
    final response = await _api.get(ApiConstants.district, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelDistrict.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelRoute>> getRoutes(String id) async {
    List<ModelRoute> dataLIst = [];

    final response = await _api.get("${ApiConstants.route}$id", headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelRoute.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  // Future<DoubleResponse> create({required CreateLead model}) async {
  //   try {
  //     final response = await _api
  //         .post(ApiConstants.createLead, body: model.toJson(), headers: {});

  //     debugPrint("Response: $response");

  //     if (response['success'] == true) {
  //       return DoubleResponse(true, response['message']);
  //     } else {
  //       return DoubleResponse(false, response['message']);
  //     }
  //   } catch (e) {
  //     return DoubleResponse(
  //       false,
  //       e.toString().contains('Lead with the same phone')
  //           ? 'Lead with the same phone number already exists!'
  //           : 'Something went wrong',
  //     );
  //   }
  // }

  Future<DoubleResponse> createLead({required CreateLeadModel model}) async {
    try {
      final response = await _api
          .post(ApiConstants.createLead, body: model.toJson(), headers: {});

      debugPrint("Response: $response");

      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      return DoubleResponse(
        false,
        e.toString().contains('Lead with the same phone')
            ? 'Lead with the same phone number already exists!'
            : 'Something went wrong',
      );
    }
  }

  Future<DoubleResponse> upDateLead(
      {required ModelLeadUpdate model, required String id}) async {
    try {
      debugPrint("selected Id $id");

      final response = await _api.post("${ApiConstants.updatelead}$id/update",
          body: model.toJson(), headers: {});
      debugPrint("Response: $response");
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<Modelviewlead> getViewLead(
    String id,
  ) async {
    final response = await _api.get(
      "${ApiConstants.viewlead}$id",
      headers: {},
    );
    try {
      debugPrint("Response: $response");

      Modelviewlead data = Modelviewlead.fromJson(response["data"]);
      return data;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Modelleadlist>> getSearchlead(
      {String? searchkey, String? id, String? status}) async {
    List<Modelleadlist> dataList = [];
    debugPrint("the search key: $searchkey");
    debugPrint("the status: $status");
    try {
      String url;
      if (searchkey != null) {
        String finalStatus = status?.toLowerCase() == "opened"
            ? "Opened,Follow Up"
            : status ?? "";
        url = "${ApiConstants.searchlead}$finalStatus&customer_name=$searchkey";
      } else {
        url = ApiConstants.leadList;
      }
      final response = await _api.get(url, headers: {});
      for (var element in (response["data"] as List)) {
        dataList.add(Modelleadlist.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Modelleadlist>> getSearchOpen(
      {String? searchkey, String? id, String? status}) async {
    List<Modelleadlist> dataList = [];
    debugPrint("the search key: $searchkey");
    debugPrint("the status: $status");
    try {
      String url;
      if (searchkey != null) {
        String finalStatus = status?.toLowerCase() == "opened"
            ? "Opened,Follow Up"
            : status ?? "";
        url = "${ApiConstants.searchlead}$finalStatus&customer_name=$searchkey";
      } else {
        url = ApiConstants.openList;
      }
      final response = await _api.get(url, headers: {});
      debugPrint("Response: $response");

      for (var element in (response["data"] as List)) {
        dataList.add(Modelleadlist.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Modelleadlist>> getSearchWon(
      {String? searchkey, String? id, String? status}) async {
    List<Modelleadlist> dataList = [];
    debugPrint("the search key: $searchkey");
    debugPrint("the status: $status");
    try {
      String url;
      if (searchkey != null) {
        String finalStatus = status ?? "";
        url = "${ApiConstants.searchlead}$finalStatus&customer_name=$searchkey";
      } else {
        url = ApiConstants.wonList;
      }
      final response = await _api.get(url, headers: {});
      debugPrint("Response: $response");

      for (var element in (response["data"] as List)) {
        dataList.add(Modelleadlist.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Modelleadlist>> getSearcLost(
      {String? searchkey, String? id, String? status}) async {
    List<Modelleadlist> dataList = [];
    debugPrint("the search key: $searchkey");
    debugPrint("the status: $status");
    try {
      String url;
      if (searchkey != null) {
        String finalStatus = status ?? "";
        url = "${ApiConstants.searchlead}$finalStatus&customer_name=$searchkey";
      } else {
        url = ApiConstants.lostList;
      }
      final response = await _api.get(url, headers: {});
      debugPrint("Response: $response");

      for (var element in (response["data"] as List)) {
        dataList.add(Modelleadlist.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Modelleadlist>> getLeadList(
      {String? searchkey, String? id}) async {
    List<Modelleadlist> dataLIst = [];
    debugPrint("$id");
    try {
      final response = await _api.get(
          searchkey != null
              ? "${ApiConstants.viewlead}${id}/filter?search_key=$searchkey"
              : ApiConstants.leadList,
          headers: {});
      debugPrint("Response: $response");

      for (var element in (response["data"] as List)) {
        dataLIst.add(Modelleadlist.fromJson(element));
      }

      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> createOrder(
      {required order.CreateOrderModel model}) async {
    try {
      final response = await _api
          .post(ApiConstants.createOrder, body: model.toJson(), headers: {});
      debugPrint("Response: $response");

      if (response['success'] == true) {
        //CreateOrderModel model = CreateOrderModel.fromJson(response["data"]);
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<OrderSeachModel>> onChangeFunction(String va) async {
    List<OrderSeachModel> dataLIst = [];
    try {
      final response =
          await _api.get("${ApiConstants.orderfilterapi}$va", headers: {});
      debugPrint("Response: $response");

      for (var element in (response["data"] as List)) {
        dataLIst.add(OrderSeachModel.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Ordertype>> getOrderType() async {
    List<Ordertype> dataLIst = [];

    final response = await _api.get(ApiConstants.orderType, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(Ordertype.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<ModelProductprice> DurashineProductPrice(
      int? productid, int? productypeid) async {
    debugPrint("Response:");
    try {
      final response = await _api.post("${ApiConstants.durashineproductprice}",
          headers: {},
          body: {"product_id": productid, "product_type_id": productypeid});
      debugPrint("Response: $response");

      ModelProductprice model = ModelProductprice.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelCustomerType>> getCustomerType() async {
    List<ModelCustomerType> dataLIst = [];

    final response = await _api.get(ApiConstants.customerType, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelCustomerType.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelCustomerType>> getdealerCustomerType() async {
    List<ModelCustomerType> dataLIst = [];

    final response =
        await _api.get(ApiConstants.dealercustomerType, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelCustomerType.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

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

  Future<List<order.ProductDetail>> getProductTypes(String id) async {
    final List<order.ProductDetail> dataList = [];

    final response = await _api.post(
      ApiConstants.productTypes,
      headers: {},
      body: {"product_id": id},
    );
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataList.add(order.ProductDetail.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ProductDetail>> getleadProductTypes(String id) async {
    final List<ProductDetail> dataList = [];

    final response = await _api.post(
      ApiConstants.productTypes,
      headers: {},
      body: {"product_id": id},
    );
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataList.add(ProductDetail.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ProductDetail>> getProductSearch(String id, String key) async {
    List<ProductDetail> dataLIst = [];

    final response = await _api.post(
      ApiConstants.productTypes,
      headers: {},
      body: {"product_id": id, "search": key},
    );
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ProductDetail.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

// For create_order flow
  Future<List<order.ProductDetail>> getOrderProductSearch(
    String id,
    String key,
  ) async {
    List<order.ProductDetail> dataList = [];

    final response = await _api.post(
      ApiConstants.productTypes,
      headers: {},
      body: {"product_id": id, "search": key},
    );
    debugPrint("Response order search: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataList.add(order.ProductDetail.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error in order search is $e");
      rethrow;
    }
  }

// For lead flow
  Future<List<ProductDetail>> getLeadProductSearch(
    String id,
    String key,
  ) async {
    List<ProductDetail> dataList = [];

    final response = await _api.post(
      ApiConstants.productTypes,
      headers: {},
      body: {"product_id": id, "search": key},
    );
    debugPrint("Response lead search: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataList.add(ProductDetail.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("the error in lead search is $e");
      rethrow;
    }
  }

  Future<List<VehicleModel>> getVehicleType() async {
    List<VehicleModel> dataLIst = [];

    final response = await _api.get(ApiConstants.vehicleTypeApi, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(VehicleModel.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Orderlist>> Allorderlist(
      {String? searchkey, String? productId}) async {
    List<Orderlist> dataLIst = [];
    try {
      final response = searchkey == null
          ? await _api.get("${ApiConstants.orderList}?product_id=$productId",
              headers: {})
          : await _api.post(
              "${ApiConstants.searchorder}$searchkey&product_id=$productId");
      debugPrint("Response: $response");
      for (var element in (response["data"] as List)) {
        dataLIst.add(Orderlist.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<Vieworder> Vieworderlist(String id) async {
    try {
      final response =
          await _api.get("${ApiConstants.vieworderlist}$id", headers: {});
      debugPrint("Response: $response");

      Vieworder model = Vieworder.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Activity>> listActivity() async {
    List<Activity> dataLIst = [];

    final response = await _api.get(ApiConstants.listactivity, headers: {});
    debugPrint("Response: $response");

    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(Activity.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<ActivityMaiModel> viewActivity(String id) async {
    try {
      final response =
          await _api.get("${ApiConstants.viewactivity}$id", headers: {});
      debugPrint("Response: $response");

      ActivityMaiModel model = ActivityMaiModel.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> upDateActivity({
    required String id,
    required String recordDetails,
    required List<String> attachments,
    required List<QuestionInput> questionInputs,
  }) async {
    try {
      final response =
          await _api.post("${ApiConstants.viewactivity}$id/update", body: {
        "remarks": recordDetails,
        "attachments": attachments,
        "question_inputs": questionInputs.map((q) => q.toJson()).toList()
      }, headers: {});

      debugPrint("Response: $response");

      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<ModelTargetAchievement> TargetAchievementget(
      String selectedMonth, String selectedYear, String productCode) async {
    int month = int.parse(selectedMonth);
    int year = int.parse(selectedYear);
    final response = await _api.post(ApiConstants.targetachievement,
        headers: {},
        body: {"month": month, "year": year, "product_code": productCode});
    debugPrint("Response: $response");
    try {
      ModelTargetAchievement dataLIst =
          ModelTargetAchievement.fromJson(response["data"]);

      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }
  // final response =
  //     await _api.get("${ApiConstants.targetachievement}$va", headers: {});
  // try {
  //   if (response["data"] == null) {
  //     ModelTargetAchievement model = ModelTargetAchievement();
  //     return model;
  //   } else {
  //     ModelTargetAchievement dataLIst =
  //         ModelTargetAchievement.fromJson(response["data"]);
  //     return dataLIst;
  //   }
  // } catch (e) {
  //   debugPrint ("the error${e.toString()}");
  //   rethrow;
  // }

  Future<Modeldashboardtodayroute> getdashboardtodaytrip() async {
    final response = await _api.get(
      ApiConstants.todaytrip,
      headers: {},
    );
    debugPrint("Response: $response");
    try {
      Modeldashboardtodayroute data =
          Modeldashboardtodayroute.fromJson(response["data"]);

      return data;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> postRoute(
      {required List<Modeltodayroutelist> todayroutes,
      required int employeeId}) async {
    final response =
        await _api.post(ApiConstants.routeschedule, headers: {}, body: {
      "employee_id": employeeId,
      "routes": todayroutes,
    });
    debugPrint("Response: $response");
    try {
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Modeltodayroutelist>> Todayroutesget() async {
    List<Modeltodayroutelist> dataLIst = [];
    final response = await _api.get(ApiConstants.todaytriplist, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(Modeltodayroutelist.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<Modeltodayrouteschedule> Todayrouteschedule() async {
    final response =
        await _api.get(ApiConstants.todayrouteschedule, headers: {});
    debugPrint("Response: $response");
    try {
      Modeltodayrouteschedule data =
          Modeltodayrouteschedule.fromJson(response["data"]);

      return data;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> changeroutestatus(
      {required int customerId, required String status}) async {
    final response = await _api.post(ApiConstants.changeroutestatus,
        headers: {},
        body: {"customer_id": customerId, "customer_type": status});
    debugPrint("Response: $response");
    try {
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<ModelAreasalesOfficer> getAsobydealerid(String id) async {
    final response =
        await _api.get("${ApiConstants.areasalesofficer}$id", headers: {});
    debugPrint("Response: $response");
    try {
      ModelAreasalesOfficer data =
          ModelAreasalesOfficer.fromJson(response["data"]);

      return data;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelPurposeofvisit>> getPurposeofvisit() async {
    List<ModelPurposeofvisit> dataLIst = [];
    final response = await _api.get(ApiConstants.purposeofvisit, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelPurposeofvisit.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<Modeltypeofitems>> getTypeofitem() async {
    List<Modeltypeofitems> dataLIst = [];
    final response = await _api.get(ApiConstants.typeofitem, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(Modeltypeofitems.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelDealervisitlist>> getdealervisitlist() async {
    List<ModelDealervisitlist> dataLIst = [];
    final response = await _api.get(ApiConstants.dealervisitlist, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelDealervisitlist.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<ModelViewdealervisit> Viewdealerlist(String id) async {
    try {
      final response = await _api
          .get("${ApiConstants.viewdealerlist}$id/details", headers: {});
      debugPrint("Response: $response");
      ModelViewdealervisit model =
          ModelViewdealervisit.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelBrand>> getbrand() async {
    List<ModelBrand> dataLIst = [];
    final response = await _api.get(ApiConstants.brand, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelBrand.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<CompetitorModel>> getCompetitor() async {
    List<CompetitorModel> dataLIst = [];
    final response = await _api.get(ApiConstants.comtetitor, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(CompetitorModel.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelTypeofInfluencer>> getinfluencertype() async {
    List<ModelTypeofInfluencer> dataLIst = [];
    final response = await _api.get(ApiConstants.typeofinfluencer, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelTypeofInfluencer.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelLeadType>> getleadtype() async {
    List<ModelLeadType> dataLIst = [];
    final response = await _api.get(ApiConstants.leadtype, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelLeadType.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelLeadstatus>> getleadstatus() async {
    List<ModelLeadstatus> dataLIst = [];
    final response = await _api.get(ApiConstants.leadstatus, headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelLeadstatus.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelInfluencerList>> getinfluencervisitlist(
      {required String status, String? id}) async {
    List<ModelInfluencerList> dataLIst = [];
    final response = await _api.get(
        "${ApiConstants.influencervisitlistByStatus}$status?product_id=$id",
        headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelInfluencerList.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelInfluencerList>> searchinfluencervisitlist({
    required String search,
    required String status,
    String? id,
  }) async {
    List<ModelInfluencerList> dataList = [];
    late final response;
    String url = "${ApiConstants.influencervisitsearch}$search&status=$status";

    if (status == "Won" && id != null) {
      url = "$url&product_id=$id";
    }

    response = await _api.get(url, headers: {});
    debugPrint("Final URL: $url");
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataList.add(ModelInfluencerList.fromJson(element));
      }
      return dataList;
    } catch (e) {
      debugPrint("Error: $e");
      rethrow;
    }
  }

  Future<ModelViewinfluencervisit> Viewinfluencerlist(String id) async {
    try {
      final response =
          await _api.get("${ApiConstants.viewinfluencerlist}$id", headers: {});
      debugPrint("Response: $response");
      ModelViewinfluencervisit model =
          ModelViewinfluencervisit.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> Createinfluencer({required var model}) async {
    try {
      final response = await _api.post(ApiConstants.createinfluencer,
          body: model.toJson(), headers: {});
      debugPrint("Response: $response");
      if (response['success'] == true) {
        //CreateOrderModel model = CreateOrderModel.fromJson(response["data"]);
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> createVisitDealer({required dynamic model}) async {
    try {
      final response = await _api.post(ApiConstants.dealerVisitCreate,
          body: model.toJson(), headers: {});
      debugPrint("Response: $response");
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> updateVisitDealer(
      {required var model, required String id}) async {
    try {
      final response = await _api.post("${ApiConstants.updateinfluencer}$id",
          body: model.toJson(), headers: {});
      debugPrint("Response: $response");
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<Modeltravelmethod> travelMethod() async {
    try {
      final response =
          await _api.get("${ApiConstants.travelmethod}", headers: {});
      debugPrint("Response: $response");
      Modeltravelmethod model = Modeltravelmethod.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<String>> leavetype() async {
    List<String> dataLIst = [];

    final response = await _api.post("${ApiConstants.leavetype}", headers: {});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(element);
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> entryleave({
    required String leaveDate,
    required String remark,
    required String leaveType,
    required String latitude,
    required String longitude,
  }) async {
    try {
      final response = await _api.post(
        ApiConstants.entryleave,
        headers: {},
        body: {
          "leave_date": leaveDate,
          "remarks": remark,
          "leave_type": leaveType,
          "latitude": latitude,
          "longitude": longitude,
        },
      );
      debugPrint("Response: $response");
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> addentry(TravelEntry entry) async {
    try {
      final response = await _api.post(
        ApiConstants.adddayentry,
        headers: {},
        body: entry.toJson(),
      );
      debugPrint("Response: $response");
      if (response['success'] == true) {
        return DoubleResponse(true, response['message']);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<ModelDayendSummary> addentry_sfgrid(
      {required String fromDate, required String toDate}) async {
    try {
      final response = await _api.post(ApiConstants.adddaysummary,
          headers: {}, body: {"from_date": fromDate, "to_date": toDate});
      debugPrint("Response: $response");
      ModelDayendSummary model = ModelDayendSummary.fromJson(response["data"]);
      return model;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> Punchin(
      String? latitude,
      String? longitude,
      String totalHours,
      double Startingodometer,
      String remarks,
      List<String>? attachments) async {
    final response = await _api.post(ApiConstants.punchin, headers: {}, body: {
      "latitude": latitude,
      "longitude": longitude,
      "total_active_hours": totalHours,
      "starting_km": Startingodometer,
      "starting_attachment": attachments,
      "starting_remarks": remarks,
    });
    debugPrint("Response: $response");

    try {
      if (response['success'] == true) {
        ModelPunchin dataLIst = ModelPunchin.fromJson(response["data"]);
        return DoubleResponse(true, dataLIst);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> Punchout(String totalHours, double EndingKilometer,
      String remarks, List<String>? attachments) async {
    final response = await _api.post(ApiConstants.punchout, headers: {}, body: {
      "total_active_hours": totalHours,
      "ending_km": EndingKilometer,
      "ending_attachment": attachments,
      "ending_remarks": remarks,
    });
    debugPrint("Response: $response");

    try {
      if (response['success'] == true) {
        ModelPunchout dataLIst = ModelPunchout.fromJson(response["data"]);
        return DoubleResponse(true, dataLIst);
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> getattendance() async {
    final response = await _api.get(
      ApiConstants.getattendance,
      headers: {},
    );
    debugPrint("Response: $response");

    try {
      Modeltodayattendance dataLIst =
          Modeltodayattendance.fromJson(response["data"]);

      if (response['success'] == true) {
        return DoubleResponse(
            true, Modeltodayattendance.fromJson(response["data"]));
      } else {
        return DoubleResponse(false, response['message']);
      }
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<List<ModelGetAttendanceSummary>> getattendancesummary(
      {required String fromDate, required String toDate}) async {
    List<ModelGetAttendanceSummary> dataLIst = [];

    final response = await _api.post(ApiConstants.getattendancesummary,
        headers: {}, body: {"from_date": fromDate, "to_date": toDate});
    debugPrint("Response: $response");
    try {
      for (var element in (response["data"] as List)) {
        dataLIst.add(ModelGetAttendanceSummary.fromJson(element));
      }
      return dataLIst;
    } catch (e) {
      debugPrint("the error is here $e");
      rethrow;
    }
  }

  Future<DoubleResponse> leaveentry_post(String id, String fromdate,
      String todate, String leaveduration, String reason) async {
    final response =
        await _api.post(ApiConstants.leaveentry, headers: {}, body: {
      "leave_type_id": id,
      "from_date": fromdate,
      "to_date": todate,
      "leave_duration": leaveduration,
      "reason": reason
    });
    debugPrint("Response: $response");

    if (response['success'] == true) {
      return DoubleResponse(true, response['message']);
    } else {
      return DoubleResponse(false, response['message']);
    }
  }

  // Future<List<ModelLeavetype>> getlevetype() async {
  //   List<ModelLeavetype> dataLIst = [];
  //   final response = await _api.get(ApiConstants.leavetype, headers: {});

  //   try {
  //     for (var element in (response["data"] as List)) {
  //       dataLIst.add(ModelLeavetype.fromJson(element));
  //     }
  //     return dataLIst;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // Future<List<ModelPreviousleave>> Previousleave() async {
  //   List<ModelPreviousleave> dataLIst = [];

  //   final response = await _api.get(ApiConstants.leaveentry, headers: {});

  //   try {
  //     for (var element in (response["data"] as List)) {
  //       dataLIst.add(ModelPreviousleave.fromJson(element));
  //     }
  //     return dataLIst;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // Future<List<Modelleavedetails>> leavedetails(String id) async {
  //   List<Modelleavedetails> dataLIst = [];
  //   final response =
  //       await _api.get("${ApiConstants.leavedetails}/$id", headers: {});
  //   try {
  //     for (var element in (response["data"] as List)) {
  //       dataLIst.add(Modelleavedetails.fromJson(element));
  //     }
  //     return dataLIst;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
  // Future<ModelUpdateclaim> updateclaim() async {
  //   final response = await _api.post(ApiConstants.updateclaim, headers: {});
  //   try {
  //     ModelUpdateclaim dataLIst = ModelUpdateclaim.fromJson(response["data"]);

  //     return dataLIst;
  //   } catch (e) {
  //     debugPrint ("the error${e.toString()}");
  //     rethrow;
  //   }
  // }
}
