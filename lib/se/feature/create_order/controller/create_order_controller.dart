import 'dart:core';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_calculation.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_scheme.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_leadlist.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_vehicle.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_ordertype.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_productprice.dart';
import 'package:prabhusteels/Se/feature/create_order/view/preview_order_screen.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/create_order/controller/preview_controller.dart';
import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';

class CreateOrderController extends GetxController {
  late final leadcontroller = Get.find<CreateLeadController>();
  late final _repository = Repository();
  int? productId;
  int? producttypeid;
  String? productName;
  int? leadId;
  bool isAdded = false;
  var isReadOnly = false.obs;
  var isAiisgend = false.obs;

  var isTypeRate = true.obs;
  final formKey = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();

  final selectedImage = <String>[].obs;
  String customerId = Variables.chooseType != "SE" ? "5" : "";

  List<Modelleadlist> leadList = [];
  Modelleadlist? leadModel = Modelleadlist();

  var ordertype = Rxn<Ordertype>();
  var orderTypesList = <Ordertype>[].obs;

  var customerTypeModel = Rxn<ModelCustomerType>();
  RxList<ModelCustomerType> customerTypeList = <ModelCustomerType>[].obs;

  DealerModel? delearModel = DealerModel();
  var dealerList = <DealerModel>[].obs;

  var products = Rxn<ProductModel>();
  var productsList = <ProductModel>[].obs;

  var productypes = Rxn<ProductDetail>();
  var productTypeList = <ProductDetail>[].obs;

  var currentDetails = <ProductDetail>[ProductDetail()].obs;

  var paymentterm = Rxn<ModelPaymentterms>();
  var paymenttermlist = <ModelPaymentterms>[].obs;

  var creditdays = Rxn<ModelCreditdays>();
  var creditdayslist = <ModelCreditdays>[].obs;

  var scheme = Rxn<ModelScheme>();
  var schemelist = <ModelScheme>[].obs;

  var OrderItemList = <OrderItem>[].obs;
  var productprice = ModelProductprice().obs;

  var vehicle = Rxn<VehicleModel>();
  RxList<VehicleModel> vehicleTypeList = <VehicleModel>[].obs;

  var customerName = TextEditingController().obs;
  var phoneController = TextEditingController().obs;
  var addressController = TextEditingController().obs;

  var dealerNameController = TextEditingController().obs;
  var dealerPhoneController = TextEditingController().obs;
  var dealerAddressController = TextEditingController().obs;

  TextEditingController billingDateController = TextEditingController();
  TextEditingController deliveryDateController = TextEditingController();
  TextEditingController productypesController = TextEditingController();
  RxList<TextEditingController> quantityController =
      <TextEditingController>[TextEditingController()].obs;
  RxList<TextEditingController> singleRate =
      <TextEditingController>[TextEditingController()].obs;
  TextEditingController SchemeController = TextEditingController();

  TextEditingController VehicleNumberController = TextEditingController();
  TextEditingController DriverNameController = TextEditingController();
  TextEditingController VehiclePhonenoController = TextEditingController();
  TextEditingController AdditionalInformationController =
      TextEditingController();
  final GlobalKey<ProductTypeSectorState> productTypeState =
      GlobalKey<ProductTypeSectorState>();
  final ScrollController _scrollController = ScrollController();
  RxList<TextEditingController> productType = [TextEditingController()].obs;
  final GlobalKey orderTypeKey = GlobalKey();
  final GlobalKey customerSectionKey = GlobalKey();
  final GlobalKey dealerSectionKey = GlobalKey();
  final GlobalKey paymentTermKey = GlobalKey();
  final GlobalKey billingDeliveryKey = GlobalKey();

  final GlobalKey vehicleCategoryKey = GlobalKey();
  final GlobalKey schemeKey = GlobalKey();
  final GlobalKey additionalInfoKey = GlobalKey();

  var tonageController = <TextEditingController>[TextEditingController()].obs;
  var totalAmount = 0.0.obs;
  var totalQuantity = 0.0.obs;
  var totalTonage = 0.0.obs;

  Future<void> scrollTo(GlobalKey key) async {
    final ctx = key.currentContext;
    if (ctx == null) return;
    await Future.delayed(const Duration(milliseconds: 100));
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 400),
      alignment: 0.2,
      curve: Curves.easeInOut,
    );
  }

  @override
  void onInit() {
    _scrollController.dispose();
    _getArguments();
    leadcontroller.getLeadList();
    if (Variables.chooseType != "Dealer") {
      getCustomerType();
    }
    getOrderType();
    getPaymentTerms();
    getCreditDays();

    getProducts();
    getProductTypes(productId ?? 1);
    if (Variables.chooseType != "Dealer") {
      getScheme(productId ?? 1);
    }
    if (Variables.chooseType != "SE") {
      getVehicleType();
    }
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
    Get.delete<CreateOrderController>();
  }

  void _getArguments() {
    if (Get.arguments != null) {
      isAiisgend.value = Get.arguments["isAssigned"];
    }
  }

  void getOrderType() async {
    debugPrint(" Getting order types...");
    try {
      final response = await _repository.getOrderType();
      orderTypesList.value = response;
    } catch (e, s) {
      debugPrint(" getOrderType -> $e");
      debugPrint(s.toString());
    }
  }

  void getCustomerType() async {
    debugPrint(" Getting customer types...");
    try {
      final response = await _repository.getCustomerType();
      customerTypeList.value = response;
      if (Variables.chooseType != "SE" && customerTypeList.isNotEmpty) {
        customerTypeModel.value = customerTypeList.firstWhere(
          (element) => element.customerTypeName == "Dealer",
          orElse: () => customerTypeList.first,
        );
      }
    } catch (e, s) {
      debugPrint(" getCustomerType -> $e");
      debugPrint(s.toString());
    }
  }
 tonnageCalculation(String piece,int i){
          final tonPerPiece =
                    currentDetails![i].singleTon ?? 0;
                    print("the dataaaa$piece");
                if(piece.isNotEmpty && piece!=null){
                    final pieces = double.tryParse(piece) ?? 1;
                      print("the dataaaa$pieces");
            
                final totalTonnage = pieces * tonPerPiece;
                tonageController[i].text = totalTonnage.toStringAsFixed(4);
               currentDetails?[i] =
                          currentDetails![i].copyWith(
                        pieces: num.tryParse(piece),
                        quantity: num.tryParse(piece),
                        tonnage: totalTonnage
                      );
                }else{
                  tonageController[i].text = tonPerPiece.toStringAsFixed(3);
                   currentDetails?[i] =
                          currentDetails![i].copyWith(
                        pieces: num.tryParse(piece),
                        quantity: num.tryParse(piece),
                        tonnage: tonPerPiece
                      );

                }
    }
  void getDealersList() async {
    debugPrint(" Getting dealers list...");
    try {
      final response = await _repository.getDealersList();
      dealerList.value = response;
    } catch (e, s) {
      debugPrint(" getDealersList -> $e");
      debugPrint(s.toString());
    }
  }

  Future<void> getPaymentTerms() async {
    debugPrint(" Getting payment terms...");
    try {
      final response = await _repository.getPaymentterms();
      paymenttermlist.value = response;
      debugPrint(" paymenttermlist: ${paymenttermlist.length} items");
    } catch (e, s) {
      debugPrint(" getPaymentTerms -> $e");
      debugPrint(s.toString());
    }
  }

  Future<void> getCreditDays() async {
    debugPrint(" Getting credit days...");
    try {
      final response = await _repository.getCreditdays();
      creditdayslist.value = response;
      debugPrint(" creditdayslist: ${creditdayslist.length} items");
    } catch (e, s) {
      debugPrint(" getCreditDays -> $e");
      debugPrint(s.toString());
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

  Future<void> getProductTypes(int productId) async {
    debugPrint(" Getting product types for productId = $productId...");
    try {
      final response = await _repository
          .getProductTypes(productId.toString()); // List<order.ProductDetail>
      productTypeList.value = response;
      debugPrint(" productTypeList: ${productTypeList.length} items");
    } catch (e, s) {
      debugPrint(" getProductTypes -> $e");
      debugPrint(s.toString());
    }
  }

  Future<void> getProductPrice(
      int? productId, int? producttypeid, int index) async {
    if (producttypeid == null || producttypeid == null) {
      debugPrint(" getProductPrice called with no productTypeId");
      return;
    }

    try {
      final response = await _repository.DurashineProductPrice(
        productId?.toInt(),
        producttypeid?.toInt(),
      );
      productprice.value = response;

      if (ProductUtils.isDurashineOrStructura(
          products.value?.productCode ?? "")) {
        tonageController.value[index].text =
            productprice.value.tonannage?.toString() ?? "";
        currentDetails.value[index] = currentDetails.value[index].copyWith(
          tonnage: productprice.value?.tonannage,singleTon: productprice.value?.tonannage
        );
        tonnageCalculation(  currentDetails.value[index].quantity.toString(),index);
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

  Future<void> getScheme(productId) async {
    debugPrint(" Getting schemes...");
    try {
      final response = await _repository.getScheme(productId);
      schemelist.value = response;
      debugPrint(" schemelist: ${schemelist.length} items");
    } catch (e, s) {
      debugPrint(" getScheme -> $e");
      debugPrint(s.toString());
    }
  }

  void getVehicleType() async {
    debugPrint(" Getting vehicle types...");
    try {
      final response = await _repository.getVehicleType();
      vehicleTypeList.value = response;
    } catch (e, s) {
      debugPrint(" getVehicleType -> $e");
      debugPrint(s.toString());
    }
  }

  void orderTypeSelection(Ordertype? value) {
    debugPrint("Order type selected: $value");
    if (ordertype.value?.orderTypeId != value?.orderTypeId) {
      productypes.value = null;
      quantityController.value = [TextEditingController()];
      singleRate.value = [TextEditingController()];
      tonageController.value = [TextEditingController()];
      currentDetails([ProductDetail()]);
      currentDetails.refresh();
      OrderItemList.clear();
      OrderItemList.refresh();
    }
    ordertype.value = value;
  }

  void customerTypeSelection(ModelCustomerType? value) {
    customerTypeModel.value = value;
    customerId = value?.customerTypeId?.toString() ?? "";
    debugPrint("Customer type id: ${customerTypeModel.value?.customerTypeId}");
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
    delearModel = model;
    dealerNameController.value.text = model.dealerName ?? "";
    if (Variables.chooseType != "SE") {
      dealerPhoneController.value.text = model.phone ?? "";
      dealerAddressController.value.text = model.address ?? "";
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
    tonageController.value= [TextEditingController()];

    currentDetails([ProductDetail()]);
    currentDetails.refresh();

    OrderItemList.clear();
    OrderItemList.refresh();

    totalQuantity.value = 0;
    totalAmount.value = 0;
    totalTonage.value = 0;
  }

  void creditDaysSelection(ModelCreditdays value) {
    creditdays.value = value;
  }

  void schemeSelection(ModelScheme value) {
    scheme.value = value;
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
      pieces:double.tryParse(quantityController[index].value.text) ,
        quantity: double.tryParse(quantityController[index].value.text),rate:double.tryParse(singleRate[index].value.text) );
    getProductPrice(productId, producttypeid, index);
  }

  /// Sets rate based on order type + payment term + productprice
  void productPriceRate(int index) {
      print("the price is here${ordertype.value?.orderTypeId }");
    if (ordertype.value?.orderTypeId == 2) return;
    final price = switch (paymentterm.value?.paymentTermsId) {
      1 => productprice.value.adpPrice,
      2 => productprice.value.dpPrice,
      _ => null,
    };
    print("the price is here${paymentterm.value?.paymentTermsId}");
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
      getScheme(productId ?? 1);
      totalQuantity.value = 0;
      totalAmount.value = 0;
      totalTonage.value = 0;
      productTypeState.currentState?.clearList();
      productType.value = [TextEditingController()];
    }
  }

  void vehicleSelection(VehicleModel value) {
    vehicle.value = value;
  }

  void addImage(dynamic image) {
    selectedImage.value = image;
  }

  void deleteSelectedImage(int index) {
    if (index >= 0 && index < selectedImage.length) {
      selectedImage.removeAt(index);
    } else {
      debugPrint("deleteSelectedImage: index out of range ($index)");
    }
  }

  clearType(int index) {
    productypes.value = null;
    productType[index].text = "";

    tonageController.value[index].text = "";
    if (ordertype.value?.orderTypeId == 1) {
      singleRate.value[index].text = "";
    }
    currentDetails.value[index] = currentDetails.value[index].copyWith(
        tonnage: 0,
        rate: ordertype.value?.orderTypeId == 1
            ? 0
            : currentDetails.value[index].rate);
             debugPrint("deleteSelectedImage: index out of range (${currentDetails.value[index].rate })");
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
    print("calling the data2");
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
    } 
//     else {
//       debugPrint("----- OrderItemList Details -----");
//       for (OrderItem orderItem in orderItems) {
//         if (orderItem.productDetails != null) {
//           for (ProductDetail productDetail in orderItem.productDetails!) {
//             final type = productDetail.typeName ?? 'Unknown';
//             final quantity = productDetail.quantity ?? 0;
//             final rate = productDetail.rate ?? 0;

//             debugPrint("Type: $type, Quantity: $quantity, Rate: $rate");
//             total += rate * quantity;
//             totalquantity += quantity;
//             debugPrint("Type: $type, Quantity: $quantity, Rate: $rate");
//           }
//         }
//       }
// print(isTypeRate.value);
//       if (isTypeRate.value) {
//         totalAmount.value = total;
//         totalQuantity.value = totalquantity;
//         debugPrint("totalAmount.value : ${totalAmount.value} Quantity: ${totalQuantity.value}, Rate");
//       } else {
//         totalAmount.value = total;
//         totalQuantity.value = totalquantity;
//         debugPrint("totalAmount.value : ${totalAmount.value} Quantity: ${totalQuantity.value}, Rate");
//       }
//       debugPrint(
//           "bool: ${isTypeRate.value}, total: ${totalAmount.value}, Quantity: ${totalQuantity.value}");
//     }
  
  void totalRateAndAmountDurashine(List<OrderItem> orderItems) {
    print("calling the data1");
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
  // void totalRateAndAmountDurashine(List<OrderItem> orderItems) {                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
  //   double total = 0.0;
  //   double totalquantity = 0.0;
  //   double tonnage = 0.0;

  //   double _parseDouble(String? text) =>
  //       double.tryParse(text?.trim() ?? "") ?? 0.0;

  //   // ========== CASE 1: No orderItems, use currentDetails ==========
   
  //     debugPrint("----- Current Details (Manual Additions) -----");
  //     for (final detail in currentDetails) {
  //       final String type = detail.typeName ?? 'Unknown';
  //       final num quantity = detail.quantity ?? 0.0;
  //       final num amount = detail.rate ?? 0.0;
  //       final num tonnagePerUnit = detail.tonnage ?? 0.0;

  //       debugPrint("Type: $type, Quantity: $quantity, Rate: $amount");

  //       total += amount *tonnagePerUnit;
  //       totalquantity += quantity;
  //       tonnage += tonnagePerUnit;
  //       debugPrint("tonnage: $tonnage");
  //     }

  //     if (isTypeRate.value) {
  //       // live row not yet added: include it in preview

  //       totalAmount.value = total;
  //       totalQuantity.value = totalquantity;
  //       totalTonage.value = tonnage; // ✅ use sum, not only current
  //     } else {
  //       totalAmount.value = total;
  //       totalQuantity.value = totalquantity;
  //       totalTonage.value = tonnage;
  //     }

  //     return;
    

  //   // // ========== CASE 2: We have orderItems ==========
  //   // debugPrint("----- OrderItemList Details -----");
  //   // for (final orderItem in orderItems) {
  //   //   final productDetails = orderItem.productDetails;
  //   //   if (productDetails == null || productDetails.isEmpty) continue;

  //   //   for (final detail in productDetails) {
  //   //     final String type = detail.typeName ?? 'Unknown';
  //   //     final num quantity = detail.quantity ?? 0.0;
  //   //     final num rate = detail.rate ?? 0.0;
  //   //     final num tonnagePerUnit = detail.tonnage ?? 0.0;

  //   //     debugPrint("Type: $type, Quantity: $quantity, Rate: $rate");

  //   //     total += rate * quantity;
  //   //     totalquantity += quantity;
  //   //     tonnage += tonnagePerUnit * quantity;
  //   //     debugPrint("tonnage: $tonnage");
  //   //   }
  //   // }

  //   // if (isTypeRate.value) {
  //   //   // live row preview with existing orderItems

  //   //   totalAmount.value = total;
  //   //   totalQuantity.value = totalquantity;
  //   //   totalTonage.value = tonnage; // ✅ keep previous tonnage
  //   // } else {
  //   //   totalAmount.value = total;
  //   //   totalQuantity.value = totalquantity;
  //   //   totalTonage.value = tonnage;
  //   // }

  //   // debugPrint(
  //   //   "isTypeRate: ${isTypeRate.value}, "
  //   //   "totalAmount: ${totalAmount.value}, "
  //   //   "totalQuantity: ${totalQuantity.value}, "
  //   //   "totalTonage: ${totalTonage.value}",
  //   // );
  // }

  void removeMoreItem(int index) {
    if (index < 0 || index >= currentDetails.length) {
      debugPrint("removeMoreItem: index out of range ($index)");
      return;
    }
    currentDetails.removeAt(index);
        quantityController.value.removeAt(index);
    singleRate.value.removeAt(index);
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

  Future<void> handleContinue() async {
    final isForm0Valid = formKey.currentState?.validate() == true;
    final isForm1Valid = formKey1.currentState?.validate() == true;
    final selectedProduct = products.value?.productCode;
    final isTata = ProductUtils.isTataTisconOrWiron("${selectedProduct}");

    bool isForm2Valid = true;

    if (!isTata) {
      isForm2Valid = formKey2.currentState?.validate() == true;
    }

    // 1. Order Type
    if (ordertype.value == null) {
      await scrollTo(orderTypeKey);
      return;
    }

    // 2. CUSTOMER SECTION (only when customerType != Dealer)
    if (Variables.chooseType != "Dealer") {
      final isCustomerDealer =
          customerTypeModel.value?.customerTypeName == "Dealer";

      if (!isCustomerDealer) {
        // For non-dealer customers, make sure customer selected
        if (customerName.value.text.trim().isEmpty ||
            phoneController.value.text.trim().isEmpty ||
            addressController.value.text.trim().isEmpty) {
          await scrollTo(customerSectionKey);
          return;
        }
      }
      final dealerRequired = true;
      final dealerNameEmpty = dealerNameController.value.text.trim().isEmpty;
      // final dealerPhoneEmpty = dealerPhoneController.value.text.trim().isEmpty;
      // final dealerAddressEmpty =
      //     dealerAddressController.value.text.trim().isEmpty;

      if (dealerRequired && dealerNameEmpty) {
        await scrollTo(dealerSectionKey);
        return;
      }
    }

    // 3. DEALER SECTION (for logins where Dealer is mandatory)
    //  adjust this based on your real business rule

    // 4. Payment Terms
    if (paymentterm.value == null) {
      await scrollTo(paymentTermKey);
      return;
    }

    // 5. Billing / Delivery Date check
    if (billingDateController.text.trim().isEmpty ||
        (Variables.chooseType != "SE" &&
            deliveryDateController.text.trim().isEmpty)) {
      await scrollTo(billingDeliveryKey);
      return;
    }

    // 6. Credit days (if payment terms is Credit; add a key if needed)
    // if (paymentterm.value?.paymentTermsId == 2 && creditdays.value == null) {
    //   //  await scrollTo(creditDaysKey); // if you add such a key
    //   return;
    // }

    // 7. Vehicle Category
    if (Variables.chooseType != "SE" && vehicle.value == null) {
      await scrollTo(vehicleCategoryKey);
      return;
    }

    // // 8. Scheme (if order type = 2 and Scheme mandatory)
    if (Variables.chooseType != "SE" &&
        Variables.chooseType != "Dealer" &&
        ordertype.value?.orderTypeId == 2 &&
        SchemeController.text.trim().isEmpty) {
      await scrollTo(schemeKey);
      return;
    }

    if (isForm0Valid && isForm1Valid && isForm2Valid) {
      continueController();

      return;
    }
  }

  void continueController() {
    debugPrint("Added: $isAdded, isTypeRate: ${isTypeRate.value}");
    final selectedProduct = products.value;
    OrderItemList.clear();
    if (currentDetails.isNotEmpty) {
      OrderItemList.add(
        OrderItem(
          productId: productId,
          name: productName,
          productCode: products.value?.productCode,
          totalQuantity: totalQuantity.value,
          totalTonnage: totalTonage.value,
          productDetails: List.from(currentDetails),
        ),
      );
    }

    if (Get.isRegistered<PreviewController>()) {
      Get.delete<PreviewController>();
    }
    final createModel = CreateOrderModel(
      orderType: ordertype.value?.orderTypeId,
      customerTypeId: customerTypeModel.value?.customerTypeId,
      leadId: leadId,
      dealerId: delearModel?.dealerId,
      paymentTerms: paymentterm.value?.paymentTermsId,
      creditdays: creditdays.value?.creditDay,
      status: "Pending",
      attachment: selectedImage,
      billingDate: billingDateController.text,
      deliveryDate: deliveryDateController.text,
      orderItems: OrderItemList.value,
      totalAmount: totalAmount.value,
      scheme: ordertype.value?.orderTypeId == 2
          ? SchemeController.text
          : scheme.value?.scheme,
      vehicleCategory:
          Variables.chooseType != "SE" ? vehicle.value?.vehicleCategoryId : 1,
      vehicleType: Variables.chooseType != "SE"
          ? vehicle.value?.vehicleCategoryName
          : "",
      vehicleNumber:
          Variables.chooseType != "SE" ? VehicleNumberController.text : "",
      driverName: Variables.chooseType != "SE" ? DriverNameController.text : "",
      driverPhone:
          Variables.chooseType != "SE" ? VehiclePhonenoController.text : "",
      additionalInformation: AdditionalInformationController.text,
    );

   
  
    Get.toNamed(
      PreviewOrderScreen.routeName,
      arguments: {
        "Lead": leadModel,
        "orderType": ordertype.value?.orderTypeName,
        "customer_type": customerTypeModel.value?.customerTypeName,
        "dealer": delearModel,
        "payment_type": paymentterm.value?.paymentTermsName,
        "quantity": totalQuantity.value.toString(),
        "create_model": createModel,
      },
    );
  }

  clear() {
    ordertype.value = null;
    products.value = null;
    vehicle.value = null;
    leadId = null;
    productId = null;
    productName = "";
    leadModel = null;
    //schemeValue.value="";
    // customerType.value = null;
    productypes.value = null;
    productsList.clear();
    productTypeList.clear();
    selectedImage.clear();

    customerName.value.clear();
    phoneController.value.clear();
    addressController.value.clear();

    dealerAddressController.value.clear();
    dealerPhoneController.value.clear();

    billingDateController.clear();
    deliveryDateController.clear();

    SchemeController.clear();
    AdditionalInformationController.clear();

    VehicleNumberController.clear();
    DriverNameController.clear();
    VehiclePhonenoController.clear();
  }

  void clearProductItemsAndCalculation() {
    currentDetails.clear();
    OrderItemList.clear();
    totalQuantity.value = 0;
    totalAmount.value = 0;
    totalTonage.value = 0;
  }

  clearCustomerValues() {
    customerName.value.text = "";
    phoneController.value.text = "";
    addressController.value.text = "";
    leadId = null;
    leadModel = null;
  }

  void dealerAssignValueClear() {
    delearModel = null;
    dealerNameController.value.clear();

    if (Variables.chooseType != "SE") {
      dealerPhoneController.value.clear();
      dealerAddressController.value.clear();
    }
  }
}