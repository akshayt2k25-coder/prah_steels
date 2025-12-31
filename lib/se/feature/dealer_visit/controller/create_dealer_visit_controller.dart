import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_vehicle.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_brand.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_ordertype.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_typeofitem.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_productprice.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/preview_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_areasalesofficer.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_purposeofvisit.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/preview_create_dealer_visit.dart';
import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_createdealervisit_for_gift.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_createdealervisit_for_stock.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_createdealervisit_for_casualvisit.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_calculation.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';

class CreateDealerVisit_Controller extends GetxController {
  late final leadcontroller = Get.find<CreateLeadController>();
  late final _repository = Repository();

  RxString brandcheckbox = ''.obs;
  RxString newOrderValue = ''.obs;
  RxBool checkBoxValidator = false.obs;
  bool validateSelection() {
    if (brandcheckbox.value.isEmpty) {
      checkBoxValidator.value = false;
      return false;
    }
    checkBoxValidator.value = true;
    return true;
  }

  final GlobalKey<ProductTypeSectorState> productTypeState =
      GlobalKey<ProductTypeSectorState>();
  int? productId;
  int? producttypeid;
  String? productName;
  int? leadId;
  bool isAdded = false;
  var isReadOnly = false.obs;
  var isAiisgend = false.obs;
  var isTypeRate = true.obs;
  var productprice = Rxn<ModelProductprice>();
  final formKey = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKeyOrder = GlobalKey<FormState>(); // for casual new order
  final formKeyGift = GlobalKey<FormState>(); // for gift marketing
  final formKeyStock = GlobalKey<FormState>();
  final selectedImage = <String>[].obs;
  var stocks = <Stock>[].obs;
  RxList<TextEditingController> productType = [TextEditingController()].obs;
  String customerId = Variables.chooseType != "SE" ? "5" : "";

  List<Modelleadlist> leadList = [];
  Modelleadlist? leadModel = Modelleadlist();

  DealerModel? delearModel = DealerModel();

  var areasalesofficer = Rxn<ModelAreasalesOfficer>();

  var purposeofVisit = Rxn<ModelPurposeofvisit>();
  var purposeofVisitList = <ModelPurposeofvisit>[].obs;

  var Typeofitem = Rxn<Modeltypeofitems>();
  var TypeofitemList = <Modeltypeofitems>[].obs;

  var brand = Rxn<ModelBrand>();
  var brandList = <ModelBrand>[].obs;

  var orderType = Rxn<Ordertype>();
  var orderTypesList = <Ordertype>[].obs;

  var customerType = Rxn<ModelCustomerType>();
  RxList<ModelCustomerType> customerTypeList = <ModelCustomerType>[].obs;
  var totalTonage = 0.0.obs;
  var products = Rxn<ProductModel>();
  var productsList = <ProductModel>[].obs;

  var productypes = Rxn<ProductDetail>();
  var productTypeList = <ProductDetail>[].obs;

  var currentDetails = <ProductDetail>[ProductDetail()].obs;

  var paymentterm = Rxn<ModelPaymentterms>();
  var paymenttermlist = <ModelPaymentterms>[].obs;

  var creditdays = Rxn<ModelCreditdays>();
  var creditdayslist = <ModelCreditdays>[].obs;
  var selectedQuantityType = "".obs;
  var tonageController = <TextEditingController>[TextEditingController()].obs;
  var OrderItemList = <OrderItem>[].obs;

  var vehicle = Rxn<VehicleModel>();
  RxList<VehicleModel> vehicleTypeList = <VehicleModel>[].obs;
  var quantityTypeList = <String>[].obs;
  var dealerNameController = TextEditingController().obs;
  var dealercodeController = TextEditingController().obs;
  var districtController = TextEditingController().obs;
  var areasalesofficerController = TextEditingController().obs;
  var commonController = TextEditingController().obs;

  var customerName = TextEditingController().obs;
  var phoneController = TextEditingController().obs;
  var addressController = TextEditingController().obs;

  TextEditingController RemarksController = TextEditingController();
  TextEditingController QuantityController = TextEditingController();

  TextEditingController billingDateController = TextEditingController();
  TextEditingController deliveryDateController = TextEditingController();
  TextEditingController productypesController = TextEditingController();
  RxList<TextEditingController> quantityController =
      <TextEditingController>[TextEditingController()].obs;

  TextEditingController VehicleNumberController = TextEditingController();
  TextEditingController DriverNameController = TextEditingController();
  TextEditingController VehiclePhonenoController = TextEditingController();

  TextEditingController AdditionalInformationController =
      TextEditingController();
  RxList<TextEditingController> singleRate =
      <TextEditingController>[TextEditingController()].obs;
  var totalAmount = 0.0.obs;
  var totalQuantity = 0.0.obs;
  var asoFetchError = false.obs;

  void onInit() {
    clear();
    _getArguments();
    leadcontroller.getLeadList();
    getBrand();
    getPurposeofVisit();
    getTypeofitem();
    getCustomerType();
    getOrderType();
    getPaymentTerms();
    getCreditdays();
    getProducts();
    getProductTypes(productId ?? 1);
    if (Variables.chooseType != "SE") {
      getVehicleType();
    }
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
    Get.delete<CreateDealerVisit_Controller>();
  }

  void _getArguments() {
    if (Get.arguments != null) {
      isAiisgend.value = Get.arguments["isAssigned"];
    }
  }

  void getareasalesofficer(String dealerId) async {
    debugPrint("calling initially get areasalesofficer");
    try {
      final response = await _repository.getAsobydealerid(dealerId);
      areasalesofficer.value = response;
      areasalesofficerController.value.text =
          areasalesofficer.value?.asoName ?? "";
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  void getPurposeofVisit() async {
    debugPrint("calling initially get purpose of visit");
    try {
      final response = await _repository.getPurposeofvisit();
      purposeofVisitList.value = response;
      purposeofVisitList.refresh();
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  void getTypeofitem() async {
    debugPrint("calling initially get type of item");
    try {
      final response = await _repository.getTypeofitem();
      TypeofitemList.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  void getBrand({String? searchkey}) async {
    try {
      var response = await _repository.getbrand();
      brandList.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  void getOrderType() async {
    debugPrint("calling initially get order type");
    try {
      final response = await _repository.getOrderType();
      orderTypesList.value = response;
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  void getCustomerType() async {
    debugPrint("calling initially get customer type");
    try {
      final response = await _repository.getdealerCustomerType();
      customerTypeList.value = response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  getPaymentTerms() async {
    debugPrint("calling initially get Payment terms");
    try {
      final response = await _repository.getPaymentterms();
      paymenttermlist.value = response;
      debugPrint("calling get Paymentterms${paymenttermlist.value}");
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  getCreditdays() async {
    debugPrint("calling initially get credit days");
    try {
      final response = await _repository.getCreditdays();
      creditdayslist.value = response;
      debugPrint("calling  get creditdays${creditdayslist.value}");
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> getProducts() async {
    debugPrint(" Getting products...");
    try {
      final response = await _repository.getProducts();
      productsList.value = response;
      if (productsList.isNotEmpty) {
        products.value = productsList.first;
        productId = products.value?.productId;
        getProductTypes(productId ?? 1);
        productName = products.value?.productName;
      }
    } catch (e, s) {
      debugPrint(" getProducts -> $e");
      debugPrint(s.toString());
    }
  }

  clearType(int index) {
    productypes.value = null;
    productType[index].text = "";
    productprice.value = null;
    tonageController.value[index].text = "";
    currentDetails.value[index] =
        currentDetails.value[index].copyWith(tonnage: 0, singleTon: 0);
  }

  removeMoreitemDurashine(int index) {
    print("remove");
    currentDetails?.removeAt(index);
    quantityController.value.removeAt(index);
    tonageController.value.removeAt(index);
    singleRate.value.removeAt(index);
    productType.value.removeAt(index);
    totalRateAndAmountDurashine(OrderItemList);
  }

  getProductTypes(int productId) async {
    debugPrint("calling initially get Products types");
    try {
      final response = await _repository.getProductTypes(productId.toString());
      productTypeList.value = response;
      debugPrint("calling  get Products${productTypeList.value}");
    } catch (e) {
      debugPrint(" getProductTypes -> $e");
      debugPrint("the error is $e");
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
        tonageController.value[index].text =
            productprice.value?.tonannage?.toString() ?? "";
        currentDetails.value[index] = currentDetails.value[index].copyWith(
            tonnage: productprice.value?.tonannage,
            singleTon: productprice.value?.tonannage);
        tonnageCalculation(
            currentDetails.value[index].quantity.toString(), index);
      }

      productPriceRate(index);
      ProductUtils.isDurashineOrStructura(products.value?.productCode ?? "")
          ? totalRateAndAmountDurashine(OrderItemList.value)
          : totalRateAndAmount(OrderItemList.value);
    } catch (e, s) {
      debugPrint(" getProductPrice -> $e");
      debugPrint(s.toString());
    }
  }

  void getVehicleType() async {
    debugPrint("calling initially get vehicle type");
    try {
      final response = await _repository.getVehicleType();
      vehicleTypeList.value = response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  PurposevisitSelection(ModelPurposeofvisit va) {
    purposeofVisit.value = va;
  }

  TypeofitemSelection(Modeltypeofitems va) {
    Typeofitem.value = va;
  }

  BrandSelection(ModelBrand va) {
    brand.value = va;
  }

  void orderTypeSelection(Ordertype? value) {
    debugPrint("Order type selected: $value");
    if (orderType.value?.orderTypeId != value?.orderTypeId) {
      productypes.value = null;
      // quantityController.value = [TextEditingController()];
      // singleRate.value = [TextEditingController()];
      // tonageController.value = [TextEditingController()];
      currentDetails([ProductDetail()]);
      currentDetails.refresh();
      OrderItemList.clear();
      OrderItemList.refresh();
    }
    orderType.value = value;
  }

  void customerTypeSelection(ModelCustomerType? value) {
    customerType.value = value;
    customerId = value?.customerTypeId?.toString() ?? "";
    debugPrint("Customer type id: ${customerType.value?.customerTypeId}");
  }

  void customerSelection(List<Modelleadlist> list) {
    if (list.isNotEmpty) {
      final item = list.first;
      customerName.value.text = item.customerName ?? "";
      phoneController.value.text = item.phone ?? "";
      addressController.value.text = item.address ?? "";
      leadId = item.id;
      leadModel = item;
      debugPrint("Lead id: $leadId");
    } else {
      customerName.value.clear();
      phoneController.value.clear();
      addressController.value.clear();
      leadId = null;
      leadModel = null;
    }
  }

  void dealerSelection(DealerModel model) {
    if (model.dealerId != delearModel?.dealerId) {
      delearModel = model;
      dealerNameController.value.text = model.dealerName ?? "";
      dealercodeController.value.text = model.dealerCode ?? "";
      districtController.value.text = model.district ?? "";
      getareasalesofficer(model.dealerId.toString());
    }
  }

  void _selectPaymentTerm(ModelPaymentterms value) {
    paymentterm.value = value;
    productypesController.text = "";
  }

  void paymentTermSelection(ModelPaymentterms value) {
    debugPrint("Payment term selected: $value");
    _selectPaymentTerm(value);
    productypes.value = null;
    quantityController.value = [TextEditingController()];
    singleRate.value = [TextEditingController()];
    tonageController.value = [TextEditingController()];

    currentDetails([ProductDetail()]);
    currentDetails.refresh();

    OrderItemList.clear();
    OrderItemList.refresh();

    totalQuantity.value = 0;
    totalAmount.value = 0;
    totalTonage.value = 0;
  }

  CreditdaysSelection(ModelCreditdays va) {
    creditdays.value = va;
  }

  Future<void> singleTypeSelection(ProductDetail? value, int index) async {
    productypes.value = value;
    producttypeid = value?.productTypeId;
    if (ProductUtils.isDurashineOrStructura(
        products.value?.productCode ?? "")) {
      productType[index].text = value?.typeName ?? "";
    }

    currentDetails.value[index] = value!;
    currentDetails.value[index] = currentDetails.value[index].copyWith(
        quantity: double.tryParse(quantityController[index].value.text));
    getProductPrice(productId, producttypeid, index);
  }

  tonnageCalculation(String piece, int i) {
    final tonPerPiece = currentDetails![i].singleTon ?? 0;
    print("the dataaaa$piece");
    print("the tonPerPiece$tonPerPiece");
    if (piece.isNotEmpty && piece != null) {
      final pieces = double.tryParse(piece) ?? 1;
      print("the dataaaa$pieces");

      final totalTonnage = pieces * tonPerPiece;
      tonageController[i].text = totalTonnage.toStringAsFixed(4);
      currentDetails?[i] = currentDetails![i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: totalTonnage);
    } else {
      tonageController[i].text = tonPerPiece.toStringAsFixed(4);
      currentDetails?[i] = currentDetails![i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: tonPerPiece);
    }
  }

  /// Sets rate based on order type + payment term + productprice
  void productPriceRate(int index) {
    if (orderType.value?.orderTypeId == 2) return;
    final price = switch (paymentterm.value?.paymentTermsId) {
      1 => productprice.value?.adpPrice,
      2 => productprice.value?.dpPrice,
      _ => null,
    };
    singleRate.value[index].text = price?.toString() ?? "";
    currentDetails[index] = currentDetails[index].copyWith(
      rate: price,
    );
  }

  void productSelection(ProductModel value) {
    if (value.productId != productId) {
      productId = value.productId;
      productName = value.productName;
      products.value = value;
      productypes.value = null;
      quantityController.value = [TextEditingController()];
      singleRate.value = [TextEditingController()];
      tonageController.value = [TextEditingController()];
      currentDetails([ProductDetail()]);
      OrderItemList.clear();
      getProductTypes(productId ?? 1);
      totalQuantity.value = 0;
      totalAmount.value = 0;
      totalTonage.value = 0;
      productTypeState.currentState?.clearList();
      productType.value = [TextEditingController()];
    }
  }

  VehicleSelection(VehicleModel va) {
    vehicle.value = va;
  }

  addImages(va) {
    selectedImage.value = va;
  }

  void deleteSelectedImage(int index) {
    if (index >= 0 && index < selectedImage.length) {
      selectedImage.removeAt(index);
    } else {
      debugPrint("deleteSelectedImage: index out of range ($index)");
    }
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
    tonageController.value.add(TextEditingController());
    productType.value.add(TextEditingController());
    totalRateAndAmountDurashine(OrderItemList);
    update();
  }

  totalRateAndAmount(List<OrderItem> orderItems) {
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
    }
    if (isTypeRate.value) {
      totalAmount.value = total;
      totalQuantity.value = totalquantity;
      debugPrint(
          "bool: ${isTypeRate.value}, Total: ${totalAmount.value}, Quantity: ${totalQuantity.value}");
    } else {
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
  }

  void totalRateAndAmountDurashine(List<OrderItem> orderItems) {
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
  }

  void addMoreStock() {
    stocks.value.add(Stock(
        brand: brand.value?.name,
        type: brandcheckbox.value,
        quantity: num.tryParse(QuantityController.value.text)));
    brand.value = null;
    brandcheckbox.value = "";
    QuantityController.clear();
  }

  void removeMoreItem(int index) {
    if (index < 0 || index >= currentDetails.length) {
      debugPrint("removeMoreItem: index out of range ($index)");
      return;
    }
    currentDetails.removeAt(index);
    totalRateAndAmountDurashine(OrderItemList);
    if (currentDetails.isEmpty) {
      isTypeRate(true);
    }
  }

  void removeLastRateType() {
    isTypeRate(false);
    totalRateAndAmountDurashine(OrderItemList);
    quantityController.clear();
    productypes.value = null;
    productType.clear();
    singleRate.value.clear();
    totalQuantity.value = 0;
    tonageController.value.clear();
  }

  removeMoreitem(int index) {
    currentDetails.removeAt(index);
    totalRateAndAmount(OrderItemList);
  }

  Continuecontroller() {
    debugPrint("Purpose:${purposeofVisit.value?.purpose} ");
    if (Get.isRegistered<DealervisitPreviewController>()) {
      Get.delete<DealervisitPreviewController>();
    }
    if (purposeofVisit.value?.purpose == "Gift/Marketing Activity") {
      debugPrint("Visit: ${purposeofVisit.value?.purpose} ");
      var model = ModelCreateDealerVisitforGift(
          dealerId: delearModel?.dealerId,
          dealerName: delearModel?.dealerName,
          dealerCode: delearModel?.dealerCode,
          districtName: delearModel?.district,
          asoId: areasalesofficer.value?.asoId,
          areaSalesOfficeName: areasalesofficer.value?.asoName ?? "Nil",
          purposeOfVisit: purposeofVisit.value?.purpose?.replaceAll('/ ', '/'),
          attachments: selectedImage.value,
          itemName: Typeofitem.value?.type,
          itemType: Typeofitem.value?.type,
          remarks: RemarksController.text);
      Get.toNamed(PreviewDealerCreateScreen.routeName,
          arguments: {"type": purposeofVisit.value?.purpose, "gift": model});
    } else if (purposeofVisit.value?.purpose == "Stock Taking") {
      if (brandcheckbox.value.isNotEmpty &&
          (QuantityController.text.isNotEmpty || brand.value != null)) {
        stocks.value.add(Stock(
          brand: brand.value?.name,
          type: brandcheckbox.value,
          quantity: num.tryParse(QuantityController.text),
        ));
        brand.value = null;
        brandcheckbox.value = "";
        QuantityController.clear();
      }
      var model = ModelCreateDealerVisitforStock(
          dealerId: delearModel?.dealerId,
          dealerName: delearModel?.dealerName,
          dealerCode: delearModel?.dealerCode,
          districtName: delearModel?.district,
          asoId: areasalesofficer.value?.asoId,
          areaSalesOfficeName: areasalesofficer.value?.asoName ?? "Nil",
          purposeOfVisit: purposeofVisit.value?.purpose?.replaceAll('/ ', '/'),
          attachments: selectedImage.value,
          stocks: stocks.value,
          remarks: RemarksController.text ?? "N/A");
      Get.toNamed(PreviewDealerCreateScreen.routeName,
          arguments: {"type": purposeofVisit.value?.purpose, "stock": model});
    } else if (purposeofVisit.value?.purpose == "Order Taking" ||
        purposeofVisit.value?.purpose == "Casual Visit") {
      OrderItemList.add(OrderItem(
        productId: productId,
        name: productName,
        totalTonnage: totalTonage.value,
        productCode: products.value?.productCode,
        productDetails: currentDetails,
      ));

      Get.toNamed(PreviewDealerCreateScreen.routeName, arguments: {
        "Lead": leadModel,
        "type": purposeofVisit.value?.purpose,
        "customer_type": customerType.value?.customerTypeName,
        "dealer": delearModel,
        "orderType": orderType.value?.orderTypeName,
        "payment_type": paymentterm.value?.paymentTermsName,
        "quantity": totalQuantity.value.toString(),
        "casual_model": CasualOrderModel(
          dealerId: delearModel?.dealerId,
          asoId: areasalesofficer.value?.asoId,
          areaSalesOfficeName: areasalesofficer.value?.asoName ?? "Nil",
          purposeOfVisit: purposeofVisit.value?.purpose?.replaceAll('/ ', '/'),
          newOrder: newOrderValue.value,
          remarks: RemarksController.text,
          orderType: orderType.value?.orderTypeId,
          attachment: selectedImage.value,
          leadId: leadId,
          customerTypeId: customerType.value?.customerTypeId,
          paymentTermsId: paymentterm.value?.paymentTermsId,
          creditDays: creditdays.value?.creditDay,
          deliveryDate: formatDateString(deliveryDateController.text),
          billingDate: formatDateString(billingDateController.text),
          source: "dealer_visit",
          orderItems: OrderItemList.value,
          status: "Pending",
          totalAmount: totalAmount.value,
          vehicleCategoryId: vehicle.value?.vehicleCategoryId ?? 0,
          vehicleType: vehicle.value?.vehicleCategoryName ?? "N/A",
          vehicleNumber: VehicleNumberController.text,
          driverName: DriverNameController.text ?? "N/A",
          driverPhone: VehiclePhonenoController.text,
          additionalInformation: AdditionalInformationController.text,
        ),
      });
    } else {
      debugPrint("else case");
    }
  }

  String formatDateString(String date) {
    return date.replaceAll("/", "-");
  }

  bool validateCheckboxSelections() {
    if (purposeofVisit.value?.purposeId == 3 && newOrderValue.value.isEmpty) {
      return false;
    }
    return true;
  }

  void validateAndContinue() {
    debugPrint("purpose id${purposeofVisit.value?.purposeId}");
    final isMainFormValid = formKey.currentState?.validate() ?? false;
    final isTata =
        ProductUtils.isTataTisconOrWiron(products.value?.productCode ?? "");

    bool isForm2Valid = true;
    if (!isTata) {
      isForm2Valid = formKey2.currentState?.validate() == true;
    }

    if (!isMainFormValid) {
      Get.snackbar("Error", "Please fill all required fields",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }
    // if (areasalesofficerController.value.text.trim().isEmpty) {
    //   asoFetchError.value = true; // Set observable to show UI error
    //   Get.snackbar("Error", "Area Sales Officer not found",
    //       backgroundColor: Colors.red, colorText: Colors.white);
    //   return;
    // } else {
    //   asoFetchError.value = false;
    // }
    // Validate additional forms based on the purpose of visit
    bool isAdditionalFormValid = true;
    final purposeId = purposeofVisit.value?.purposeId;
    if (purposeId == 1) {
      // ✅ Gift Marketing validation
      isAdditionalFormValid = formKeyGift.currentState?.validate() ?? false;

      if (selectedImage.isEmpty) {
        isAdditionalFormValid = false;
        AppDialog.showSnackBar(
            "Validation Error", "Please attach at least 1 image");
        return; // ✅ Stop Submit
      }
    } else if (purposeId == 2) {
      // Stock taking
      isAdditionalFormValid = formKeyStock.currentState?.validate() ?? false;
    } else if (purposeId == 3) {
      // Casual
      if (!validateCheckboxSelections()) {
        Get.snackbar("Validation Error", "Please select Yes/No for New Order",
            backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }
      if (newOrderValue.value.toLowerCase() == "yes") {
        final isOrderValid = formKeyOrder.currentState?.validate() ?? false;
        final isTableValid = formKey1.currentState?.validate() ?? false;

        isAdditionalFormValid = isOrderValid && isTableValid && isForm2Valid;
      }
    } else if (purposeId == 4) {
      final isTableValid = formKey1.currentState?.validate() ?? false;

      isAdditionalFormValid = isTableValid && isForm2Valid;
    }

    if (isMainFormValid && isAdditionalFormValid) {
      Continuecontroller();
    } else {
      AppDialog.showSnackBar(
        "Validation Error",
        "Please fill all required fields",
      );
    }
  }

  clear() {
    orderType.value = null;
    products.value = null;
    vehicle.value = null;
    leadId = null;
    productId = null;
    productName = "";
    leadModel = null;
    delearModel = null;
    customerType.value = null;
    vehicleTypeList.clear();
    productypes.value = null;
    productsList.clear();
    productTypeList.clear();
    selectedImage.clear();
    customerTypeList.clear();

    customerName.value.clear();
    phoneController.value.clear();
    addressController.value.clear();

    billingDateController.clear();
    deliveryDateController.clear();
    AdditionalInformationController.clear();
    VehicleNumberController.clear();
    DriverNameController.clear();
    VehiclePhonenoController.clear();
  }

  clearCustomerValues() {
    customerName.value.text = "";
    phoneController.value.text = "";
    addressController.value.text = "";
    leadId = null;
    leadModel = null;
  }

  dealerAssignValueClear() {
    delearModel = null;
    dealerNameController.value.text = "";
    dealercodeController.value.text = "";
    districtController.value.text = "";
    areasalesofficer.value = null;
    areasalesofficerController.value.text = "";
  }

  clearProductItemsAndCalculation() {
    currentDetails.clear();
  }
}
