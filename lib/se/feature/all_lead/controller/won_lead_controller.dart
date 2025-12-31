import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_calculation.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_lead_update.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/all_lead/model/model_view_lead.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/lost_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_productprice.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_detailed_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_detailed_preview_screen.dart';

class WonLeadController extends GetxController {
  late final _repository = Repository();
  late final wonController = Get.find<OpenLeadDeatiledController>();

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey = GlobalKey<FormState>();

  final selectedImage = <String>[].obs;
  var productprice = Rxn<ModelProductprice>();
  int? productId;
  String? productName;
  var isEdit = false.obs;
  bool isAdded = false;
  RxBool isPreview = false.obs;

  var selectedId = "";
  var status = "Won".obs;
  var customerName = "".obs;

  var leadupdate = ModelLeadUpdate().obs;

  var delearModel = DealerModel().obs;
  var viewlead = Modelviewlead().obs;

  var currentDetails = <ProductDetail>[ProductDetail()].obs;

  var creditdays = Rxn<ModelCreditdays>();
  var creditdayslist = <ModelCreditdays>[].obs;

  var productTypeList = <ProductDetail>[].obs;
  var productypes = Rxn<ProductDetail>();

  var products = Rxn<ProductModel>();
  var productsList = <ProductModel>[].obs;

  var paymentterm = Rxn<ModelPaymentterms>();
  var paymenttermlist = <ModelPaymentterms>[].obs;

  var OrderItemList = <OrderItemLead>[].obs;

  var singleRate = [TextEditingController()].obs;
  RxList<TextEditingController>  tonnageController = [TextEditingController()].obs;
  var dealerController = TextEditingController().obs;
   RxList<TextEditingController> productTypes = [TextEditingController()].obs;
  RxList<TextEditingController>  quantityController = [TextEditingController()].obs;
  final GlobalKey<ProductTypeSectorState> productTypeState =
      GlobalKey<ProductTypeSectorState>();
  var totalAmount = 0.0.obs;
  var totalQuantity = 0.0.obs;
  var totalTonage = 0.0.obs;
  var CurrentdealvolumeCal = 0.0.obs;
  var balanceDealVolume = 0.0.obs;
  @override
  void onInit() {
    // clear();
    _getArguments();
    getPaymentTerms();
    getCreditDays();
    getProducts();
    getViewLead();
    super.onInit();
  }

  void _getArguments() {
    print("calling");
    if (Get.arguments != null) {
      isEdit.value = Get.arguments["isEdit"] ?? false;
      selectedId = Get.arguments["id"] ?? "";
      customerName.value = Get.arguments["name"] ?? "";
      if (Get.arguments.containsKey("data") && Get.arguments["data"] != null) {
        leadupdate.value = Get.arguments["data"];
      } else {
        leadupdate.value = ModelLeadUpdate();
      }

      final totalVolume = (viewlead.value.totalVolume != null &&
              viewlead.value.totalVolume != 0)
          ? viewlead.value.totalVolume!.toDouble()
          : (leadupdate.value.totalVolume ?? 0).toDouble();
      final wonVolume = (viewlead.value.wonVolume ?? 0).toDouble();
      final lostVolume = (viewlead.value.lostV ?? 0).toDouble();
      CurrentdealvolumeCal.value = totalVolume - (wonVolume + lostVolume);
    }
  }

  void getViewLead() async {
    try {
      debugPrint("calling view lead");
      var response = await _repository.getViewLead(selectedId);
      viewlead.value = response;
      //current deal volume calculation
      final totalVolume = (viewlead.value.totalVolume != null &&
              viewlead.value.totalVolume != 0)
          ? viewlead.value.totalVolume!.toDouble()
          : (leadupdate.value.totalVolume ?? 0).toDouble();
      final wonVolume = (viewlead.value.wonVolume ?? 0).toDouble();
      final lostVolume = (viewlead.value.lostV ?? 0).toDouble();
      CurrentdealvolumeCal.value = totalVolume - (wonVolume + lostVolume);
    } catch (e) {
      debugPrint("The error is $e");
    } finally {}
  }

  Future<void> getPaymentTerms() async {
    debugPrint("calling initially get Payment terms");
    try {
      final response = await _repository.getPaymentterms();
      paymenttermlist.value = response;
      debugPrint("calling get Payment terms${paymenttermlist.value}");
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> getCreditDays() async {
    debugPrint("calling initially get creditdays");
    try {
      final response = await _repository.getCreditdays();
      creditdayslist.value = response;
      debugPrint("calling  get creditdays${creditdayslist.value}");
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> getProducts() async {
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        products.value = productsList.first;
        productId = products.value?.productId;
        getProductTypes(productId ?? 1);
        productName = products.value?.productName;
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }
  clearType(int index) {
    productypes.value = null;
    productTypes[index].text = "";
    productprice.value = null;
    tonnageController.value[index].text = "";
    currentDetails.value[index] =
        currentDetails.value[index].copyWith(tonnage: 0, singleTon: 0);
  }

  removeMoreitemDurashine(int index) {
    print("remove");
    currentDetails?.removeAt(index);
    quantityController.value.removeAt(index);
    tonnageController.value.removeAt(index);
    singleRate.value.removeAt(index);
    productTypes.value.removeAt(index);
    totalRateAndAmountDurashine(OrderItemList);
  }

  Future<void> getProductTypes(int productId) async {
    debugPrint(" Getting product types for productId = $productId...");
    try {
      final List<ProductDetail> response =
          await _repository.getleadProductTypes(productId.toString());
      debugPrint("calling initially get Products $response");
      // productTypeList.clear();
        productTypeList.value = response;
      debugPrint(" productTypeList: ${productTypeList.length} items");
      productTypeList.refresh();
      // getProductPrice(
      //   productId,
      //   productypes.value?.productTypeId,
      // );
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

    tonnageCalculation(String piece, int i) {
    final tonPerPiece = currentDetails![i].singleTon ?? 0;
    print("the dataaaa$piece");
    print("the tonPerPiece$tonPerPiece");
    if (piece.isNotEmpty && piece != null) {
      final pieces = double.tryParse(piece) ?? 1;
      print("the dataaaa$pieces");

      final totalTonnage = pieces * tonPerPiece;
      tonnageController[i].text = totalTonnage.toStringAsFixed(4);
      currentDetails?[i] = currentDetails![i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: totalTonnage);
    } else {
      tonnageController[i].text = tonPerPiece.toStringAsFixed(4);
      currentDetails?[i] = currentDetails![i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: tonPerPiece);
    }
  }

  Future<void> getProductPrice(
      int? productId, int? producttypeid, int index) async {
    if (producttypeid == null || producttypeid == null) {
      debugPrint(" getProductPrice called with no productTypeId");
      return;
    }
    debugPrint(" Getting product price for productTypeId = $producttypeid...");
    try {
      final response = await _repository.DurashineProductPrice(
        productId?.toInt(),
        producttypeid?.toInt(),
      );
      productprice.value = response;
      if (ProductUtils.isDurashineOrStructura(
          products.value?.productCode ?? "")) {
        tonnageController.value[index].text =
            productprice.value?.tonannage?.toString() ?? "";
        currentDetails.value[index] = currentDetails.value[index].copyWith(
            tonnage: productprice.value?.tonannage,
            singleTon: productprice.value?.tonannage);
        tonnageCalculation(
            currentDetails.value[index].quantity.toString(), index);
      }

      debugPrint(" productprice: $productprice");
    } catch (e, s) {
      debugPrint(" getProductPrice -> $e");
      debugPrint(s.toString());
    }
  }

  selectProduct(ProductModel va) async {
    productId = va.productId;
    productName = va.productName;
    products.value = va;
    await getProductTypes(productId ?? 1);
    productypes.value = null;
    quantityController.value=[TextEditingController()];
    singleRate.value=[TextEditingController()];
    tonnageController.value=[TextEditingController()];
    currentDetails.value=[ProductDetail()];
    OrderItemList.value.clear();
    totalQuantity.value = 0.0;
    totalAmount.value = 0.0;
  }

  delealerSelection(DealerModel model) {
    delearModel.value = model;
    dealerController.value.text = model.dealerName ?? "";
  }

  selectpaymentterm(ModelPaymentterms va) {
    paymentterm.value = va;
  }

  selectcreditdays(ModelCreditdays va) {
    creditdays.value = va;
  }

  addImages(va) {
    selectedImage.value = va;
  }

  deleteSelectedImage(int index) {
    selectedImage.value.removeAt(index);
  }

  removeMoreitem(int index) {
    currentDetails.removeAt(index);
    totalRateAndAmount(OrderItemList);
  }

  Future<void> singleTypeSelection(ProductDetail? value, int index) async {
    productypes.value = value;
   var producttypeid = value?.productTypeId;
    if (ProductUtils.isDurashineOrStructura(
        products.value?.productCode ?? "")) {
      productTypes[index].text = value?.typeName ?? "";
    }

    currentDetails.value[index] = value!;
    currentDetails.value[index] = currentDetails.value[index].copyWith(
        quantity: double.tryParse(quantityController[index].value.text));
    getProductPrice(productId, producttypeid, index);
  }

  totalRateAndAmount(List<OrderItemLead> orderItems) {
    double total = 0.0;
    double totalquantity = 0.0;

    debugPrint("----- Current Details (Manual Additions) -----");
    for (var i = 0; i < currentDetails.length; i++) {
      final detail = currentDetails[i];
      final type = detail.typeName ?? 'Unknown';
      final quantity = detail.quantity ?? 0;
      final rate = detail.rate ?? 0;

      debugPrint(" Type: $type, Quantity: $quantity, Rate: $rate");

      total += rate * quantity;
      totalquantity += quantity;
    

      totalAmount.value = total;
      totalQuantity.value = totalquantity;
    }
    // }
    //  else {
    //   debugPrint("----- OrderItemList Details -----");
    //   for (OrderItem orderItem in orderItems) {
    //     if (orderItem.productDetails != null) {
    //       for (ProductDetail productDetail in orderItem.productDetails!) {
    //         final type = productDetail.typeName ?? 'Unknown';
    //         final quantity = productDetail.quantity ?? 0;
    //         final rate = productDetail.rate ?? 0;

    //         debugPrint("Type: $type, Quantity: $quantity, Rate: $rate");
    //         total += rate * quantity;
    //         totalquantity += quantity;
    //       }
    //     }
    //   }

    //   final currentQuantity = double.tryParse(quantityController.text) ?? 0.0;
    //   final currentRate = double.tryParse(singleRate.value.text) ?? 0.0;
    //   if (isTypeRate.value) {
    //     totalAmount.value = total + currentRate * currentQuantity;
    //     totalQuantity.value = totalquantity + currentQuantity;
    //   } else {
    //     totalAmount.value = total;
    //     totalQuantity.value = totalquantity;
    //   }
    //   debugPrint(
    //       "bool: ${isTypeRate.value}, total: ${totalAmount.value}, Quantity: ${totalQuantity.value}");
    // }
    calculateBalanceDealVolume();
  }


  void totalRateAndAmountDurashine(List<OrderItemLead> orderItems) {
    final DurashineTotal result;
    if (ProductUtils.isStructura(products.value?.productCode ?? "")) {
      result = calculateStructuaraTotals(currentDetails);
      totalAmount.value = result.totalAmount;
      totalQuantity.value = result.totalQuantity;
      totalTonage.value = result.totalTonnage;
    } else {
      result = calculateDurashineTotals(currentDetails);
      totalAmount.value = result.totalAmount;
      totalQuantity.value = result.totalQuantity;
      totalTonage.value = result.totalTonnage;
    }
    calculateBalanceDealVolume();
  }
  calculateBalanceDealVolume() {
    balanceDealVolume.value =
        (leadupdate.value.totalQuantity ?? 0) - (totalQuantity.value);
    print("the balance Deal Volume : ${balanceDealVolume.value}");
  }

  addMoreitem() {
    print("add");
    currentDetails.add(ProductDetail());
    quantityController.value.add(TextEditingController());
    singleRate.value.add(TextEditingController());
    totalRateAndAmount(OrderItemList);
    update();
  }

  addMoreQuantityitem() {
    currentDetails.add(ProductDetail());
    quantityController.value.add(TextEditingController());
    singleRate.value.add(TextEditingController());
    tonnageController.value.add(TextEditingController());
    productTypes.value.add(TextEditingController());
    totalRateAndAmountDurashine(OrderItemList);
    update();
  }

  void removeMoreItem(int index) {
    if (index < 0 || index >= currentDetails.length) {
      debugPrint("removeMoreItem: index out of range ($index)");
      return;
    }
    currentDetails.removeAt(index);
    totalRateAndAmountDurashine(OrderItemList);
    if (currentDetails.isEmpty) {}
  }

  void continuePress() {
    try {
      if (status.value == "Won") {
        final isValidMain = formKey.currentState?.validate() ?? false;
        final isValid1 = formKey1.currentState?.validate() ?? false;
        final isTata =
            ProductUtils.isTataTisconOrWiron(products.value?.productName ?? "");

        bool isForm2Valid = true;
        if (!isTata) {
          isForm2Valid = formKey2.currentState?.validate() == true;
        }

        if (!isTata) {
          isForm2Valid = formKey2.currentState?.validate() == true;
        }
        print("$isValidMain$isValid1$isForm2Valid");
        if (isValidMain && isValid1 && isForm2Valid) {
          previewLead();
        }
      } else if (status.value == "Lost") {
        Get.toNamed(LostLeaddetailedScreen.routeName, arguments: {
          "isEdit": false,
          "id": selectedId,
          "data": leadupdate.value
        });
      } else {
        Get.toNamed(LostLeaddetailedScreen.routeName);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> upDateLead() async {
    try {
      final isTata =
          ProductUtils.isTataTisconOrWiron(products.value?.productName ?? "");

      bool isForm2Valid = true;
      if (!isTata) {
        isForm2Valid = formKey2.currentState?.validate() == true;
      }

      print(formKey.currentState?.validate() == true &&
          formKey1.currentState?.validate() == true &&
          isForm2Valid);
      print("isAdded");

      if (formKey.currentState?.validate() == true &&
          formKey1.currentState?.validate() == true &&
          isForm2Valid) if (isAdded == false) {
        if (productypes.value != null) {
      
          OrderItemList.add(OrderItemLead(
            productId: productId,
            name: productName,
            totalQuantity: totalQuantity.value,
            balanceQuantity: balanceDealVolume.value,
            productDetails: currentDetails,
          ));
          print("total pieces : ${totalQuantity}");
          print("the balance Deal Volume : ${balanceDealVolume.value}");
          isAdded = true;
        }
      }

      if (OrderItemList.value.isNotEmpty) {
        try {
          OrderItemList.value[0] = OrderItemList.value[0].copyWith(
              totalQuantity: totalQuantity.value,
              balanceQuantity: balanceDealVolume.value);
          print("the balance Deal Volume : ${balanceDealVolume.value}");
        } catch (e) {
          print("the error is  $e");
        }
      }
      print(OrderItemList.value);
      final response = await _repository.upDateLead(
        id: selectedId,
        model: ModelLeadUpdate(
          typeOfVisit: isEdit.value == true
              ? wonController.selectedTypeOfVisit.value
              : leadupdate.value.typeOfVisit ?? "",
          constructionType: isEdit.value == true
              ? wonController.selectedConstructionType.value
              : leadupdate.value.constructionType ?? "",
          constructiontypename: isEdit.value == true
              ? wonController.constructionTypeOtherController.value.text
              : leadupdate.value.constructiontypename ?? "",
          stageOfConstruction: isEdit.value == true
              ? wonController.selectedStageOfConstruction.value
              : leadupdate.value.stageOfConstruction ?? "",
          leadScore: isEdit.value == true
              ? wonController.selectedLeadScore.value
              : leadupdate.value.leadScore ?? "",
          leadSource: isEdit.value == true
              ? wonController.selectedLeadSource.value
              : leadupdate.value.leadSource ?? "",
          sourceName: isEdit.value == true
              ? wonController.sourceNameController.value.text
              : leadupdate.value.sourceName ?? "",
          attachment: selectedImage,
          totalQuantity: num.tryParse(isEdit.value == true
              ? wonController.totalDealVolume.value.text
              : leadupdate.value.totalQuantity.toString() ?? ""),
          totalVolume:
              num.tryParse(leadupdate.value.totalQuantity.toString() ?? ""),
          status: status.value,
          followUpDate: isEdit.value == true
              ? convertDateFormat(
                  wonController.followUpDateController.value.text)
              : leadupdate.value.followUpDate,
          followReason: isEdit.value == true
              ? wonController.reasonForChangeController.value.text
              : leadupdate.value.followReason ?? "",
          orderDetails: OrderDetails(
            customerTypeId: wonController.viewLead.value.customerType?.id,
            dealerId: delearModel.value.dealerId,
            dealerFlagOrder: "0",
            source: "lead_won",
            paymentTermsId: paymentterm.value?.paymentTermsId,
            creditdays: creditdays.value?.creditDay.toString(),
            totalAmount: totalAmount.value,
            orderItems: OrderItemList.value,
          ),
        ),
      );
      if (response.data1) {
        AppDialog.showSnackBar('Success', response.data2);
        if (Get.isRegistered<WonLeadListController>()) {
          Get.delete<WonLeadListController>(); // Remove old instance
        }
        Get.toNamed(HomeScreen.routeName, arguments: {"type": "Won"});
      } else {
        AppDialog.showSnackBar('error', response.data2);
      }
    } catch (e) {
      AppDialog.showSnackBar('Success', e.toString());
    }
  }

  Future<void> previewLead() async {
    try {
      final isTata =
          ProductUtils.isTataTisconOrWiron(products.value?.productCode ?? "");
      bool isForm2Valid = true;
      if (!isTata) {
        isForm2Valid = formKey2.currentState?.validate() == true;
      }
      print(
          "isForm2Valid${products.value?.productCode}$isForm2Valid${formKey.currentState?.validate() == true}${formKey1.currentState?.validate()}$isAdded");
      if (formKey.currentState?.validate() == true &&
          formKey1.currentState?.validate() == true &&
          isForm2Valid)
          OrderItemList.value.clear()
;      
          OrderItemList.add(OrderItemLead(
            productId: productId,
            name: productName,
            productCode: products.value?.productCode,
            totalQuantity: totalQuantity.value,
            balanceQuantity: balanceDealVolume.value,
            productDetails: currentDetails,
          ));
        
        
      
      if (OrderItemList.value.isNotEmpty) {
        try {
          OrderItemList.value.first = OrderItemList.value.first.copyWith(
            totalQuantity: totalQuantity.value,
          );
        } catch (e) {
          debugPrint("$e");
        }
      }
      isPreview.value = true;
      var model = ModelLeadUpdate(
        paymentType: paymentterm.value?.paymentTermsName,
        paymentDays: creditdays.value?.creditDay,
        dealerName: delearModel.value.dealerName,
        dealerid: delearModel.value.dealerId,
        typeOfVisit: isEdit.value == true
            ? wonController.selectedTypeOfVisit.value
            : leadupdate.value.typeOfVisit ?? "",
        constructionType: isEdit.value == true
            ? wonController.selectedConstructionType.value
            : leadupdate.value.constructionType ?? "",
        constructiontypename: isEdit.value == true
            ? wonController.constructionTypeOtherController.value.text
            : leadupdate.value.constructiontypename ?? "",
        stageOfConstruction: isEdit.value == true
            ? wonController.selectedStageOfConstruction.value
            : leadupdate.value.stageOfConstruction ?? "",
        leadScore: isEdit.value == true
            ? wonController.selectedLeadScore.value
            : leadupdate.value.leadScore ?? "",
        leadSource: isEdit.value == true
            ? wonController.selectedLeadSource.value
            : leadupdate.value.leadSource ?? "",
        sourceName: isEdit.value == true
            ? wonController.sourceNameController.value.text
            : leadupdate.value.sourceName ?? "",
        attachment: selectedImage,
        totalQuantity: num.tryParse(isEdit.value == true
            ? wonController.totalDealVolume.value.text
            : leadupdate.value.totalQuantity.toString() ?? ""),
        totalVolume:
            num.tryParse(leadupdate.value.totalQuantity.toString() ?? ""),
        status: status.value,
        followUpDate: isEdit.value == true
            ? convertDateFormat(wonController.followUpDateController.value.text)
            : leadupdate.value.followUpDate,
        followReason: isEdit.value == true
            ? wonController.reasonForChangeController.value.text
            : leadupdate.value.followReason ?? "",
        orderDetails: OrderDetails(
          customerTypeId: wonController.viewLead.value.customerType?.id,
          dealerId: delearModel.value.dealerId,
          dealerFlagOrder: "0",
          source: "lead_won",
          paymentTermsId: paymentterm.value?.paymentTermsId,
          creditdays: creditdays.value?.creditDay.toString(),
          totalAmount: totalAmount.value,
          orderItems: OrderItemList.value,
        ),
      );
     
     
      Get.toNamed(WonleaddetailedpreviewScreen.routeName, arguments: {
        "id": selectedId,
        "name": customerName.value,
        "data": model
      });
      isPreview.value = false;
      print(model.orderDetails);
      print(model.orderDetails?.orderItems?.length);
    } catch (e) {
      AppDialog.showSnackBar('Error', e.toString());
    }
  }

  // void Sumbit() async {
  //   final response = await _repository.upDateLead(
  //     id: selectedId,
  //     model: ModelLeadUpdate(
  //       typeOfVisit: isEdit.value == true
  //           ? wonController.selectedTypeOfVisit.value
  //           : leadupdate.value.typeOfVisit ?? "",
  //       constructionType: isEdit.value == true
  //           ? wonController.selectedConstructionType.value
  //           : leadupdate.value.constructionType ?? "",
  //       constructiontypename: isEdit.value == true
  //           ? wonController.constructionTypeOtherController.value.text
  //           : leadupdate.value.constructiontypename ?? "",
  //       stageOfConstruction: isEdit.value == true
  //           ? wonController.selectedStageOfConstruction.value
  //           : leadupdate.value.stageOfConstruction ?? "",
  //       leadScore: isEdit.value == true
  //           ? wonController.selectedLeadScore.value
  //           : leadupdate.value.leadScore ?? "",
  //       leadSource: isEdit.value == true
  //           ? wonController.selectedLeadSource.value
  //           : leadupdate.value.leadSource ?? "",
  //       sourceName: isEdit.value == true
  //           ? wonController.sourceNameController.value.text
  //           : leadupdate.value.sourceName ?? "",
  //       attachment: selectedImage,
  //       totalQuantity: num.tryParse(isEdit.value == true
  //           ? wonController.totalDealVolume.value.text
  //           : leadupdate.value.totalQuantity.toString() ?? ""),
  //       totalVolume:
  //           num.tryParse(leadupdate.value.totalQuantity.toString() ?? ""),
  //       status: status.value,
  //       followUpDate: isEdit.value == true
  //           ? convertDateFormat(wonController.followUpDateController.value.text)
  //           : leadupdate.value.followUpDate,
  //       followReason: isEdit.value == true
  //           ? wonController.reasonForChangeController.value.text
  //           : leadupdate.value.followReason ?? "",
  //       orderDetails: OrderDetails(
  //         customerTypeId: wonController.viewLead.value.customerType?.id,
  //         dealerId: delearModel.value.dealerId,
  //         dealerFlagOrder: "0",
  //         source: "lead_won",
  //         paymentTermsId: paymentterm.value?.paymentTermsId,
  //         creditdays: creditdays.value?.creditDay.toString(),
  //         totalAmount: totalAmount.value,
  //         orderItems: OrderItemList.value,
  //       ),
  //     ),
  //   );
  //   if (response.data1) {
  //     AppDialog.showSnackBar('Success', response.data2);
  //     if (Get.isRegistered<WonLeadListController>()) {
  //       Get.delete<WonLeadListController>();
  //     }
  //     Get.toNamed(HomeScreen.routeName, arguments: {"type": "Won"});
  //   } else {
  //     AppDialog.showSnackBar('error', response.data2);
  //   }
  // }

  String? convertDateFormat(String date) {
    if (date.isEmpty) return null;
    final dateTime = DateFormat("dd-MM-yyyy").parse(date);
    return DateFormat("yyyy-MM-dd").format(dateTime);
  }

  clear() {
    productsList.value.clear();
    productId = null;
    productName = "";
    products.value = null;
    productTypeList.clear();
    currentDetails.clear();
    quantityController.clear();
    selectedImage.value.clear();
  }
}
