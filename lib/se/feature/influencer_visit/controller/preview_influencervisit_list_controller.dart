import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/product_calculation.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_update.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_productprice.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_opencase.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/influencer_visit_list_screen.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_previewinfluencervisit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/influencervisit_list_controller.dart';

class PreviewInfluencerVisitListController extends GetxController {
  late final _repository = Repository();
  bool isAdded = false;
  var isBusy = false.obs;
  var isLoading = false.obs;
  var isTypeRate = true.obs;
  String selecetdId = '';
  var leadstatus = "".obs;
  var selectedHintText = "".obs;
  var leadstatusList = <String>[].obs;
  final selectedImage = <String>[].obs;
  var selectedCompetitor = Rxn<CompetitorModel>();
  var model;
  int? productId;
  int? producttypeid;
  String? productName;

  var OrderItemList = <OrderItem>[].obs;
  var creditdays = Rxn<ModelCreditdays>();
  var creditdayslist = <ModelCreditdays>[].obs;
  var CompetitorList = <CompetitorModel>[].obs;

  DealerModel? delearModel = DealerModel();

  var products = Rxn<ProductModel>();
  var productList = <ProductModel>[].obs;
  var productypes = Rxn<ProductDetail>();
  var productTypeList = <ProductDetail>[].obs;
  var currentDetails = <ProductDetail>[ProductDetail()].obs;

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKeyWon = GlobalKey<FormState>();
  final formKeyLost = GlobalKey<FormState>();
  final formKeyFollowUp = GlobalKey<FormState>();

  var paymentterm = Rxn<ModelPaymentterms>();
  var paymenttermlist = <ModelPaymentterms>[].obs;
  var productprice = ModelProductprice().obs;

  var dealerNameController = TextEditingController().obs;
  var lostVolume = TextEditingController().obs;
  var lostCompitotor = TextEditingController().obs;
  RxList<TextEditingController> singleRate =
      <TextEditingController>[TextEditingController()].obs;

  var totalAmount = 0.0.obs;
  var totalQuantity = 0.0.obs;
  var totalTonage = 0.0.obs;
  var balanceDealVolume = 0.0.obs;

  TextEditingController lostvolume = TextEditingController();
  TextEditingController lostcompetitor = TextEditingController();
  TextEditingController lostreason = TextEditingController();
  RxList<TextEditingController> quantityController =
      <TextEditingController>[TextEditingController()].obs;
  RxList<TextEditingController> productType = [TextEditingController()].obs;

  final othercompetitor = TextEditingController().obs;
  var FollowupdateController = TextEditingController().obs;
  var ReasonforchangeController = TextEditingController().obs;
  final GlobalKey<ProductTypeSectorState> productTypeState =
      GlobalKey<ProductTypeSectorState>();
      
  var Viewinfluencervisit = ModelViewinfluencervisit().obs;
  var tonageController = <TextEditingController>[TextEditingController()].obs;

  @override
  void onInit() {
    super.onInit();
    _getArguments();
    PaymentTerms();
    Creditdays();
    getProducts();
    getCompetitor();
  }

  void _getArguments() {
    if (Get.arguments != null) {
      selecetdId = Get.arguments["id"];
      viewinfluencervisitcreen(selecetdId);
    }
  }

  void viewinfluencervisitcreen(String id) async {
    try {
      isLoading(true);
      debugPrint("calling dealer order detailed screen");
      var response = await _repository.Viewinfluencerlist(id);
      debugPrint("THE RESPONSE IS ${response}");
      Viewinfluencervisit.value = response;
      selectedHintText.value = Viewinfluencervisit.value.status ?? "";
      if (Viewinfluencervisit.value.status?.toLowerCase() == "follow up") {
        leadstatusList.value = ["Follow Up", "Won", "Lost"];
      } else if (Viewinfluencervisit.value.status?.toLowerCase() == "opened") {
        leadstatusList.value = [
          "Follow Up",
          "Won",
          "Lost",
        ];
      }
      leadstatus.value = Viewinfluencervisit.value.status ?? "";
      leadstatusList.refresh();
      debugPrint(
          "calling dealer order detailed screen${Viewinfluencervisit.value}");
      debugPrint("Steel Used List: ${Viewinfluencervisit.value.steelUsed}");
    } catch (_) {
    } finally {
      isLoading(false);
    }
  }

  void getCompetitor({String? searchkey}) async {
    try {
      var response = await _repository.getCompetitor();
      CompetitorList.value = response;
    } catch (_) {
      debugPrint(_.toString());
    } finally {}
  }

  PaymentTerms() async {
    debugPrint("calling initially get Payment terms");
    try {
      final response = await _repository.getPaymentterms();
      paymenttermlist.value = response;

      debugPrint("calling get Payment terms${paymenttermlist.value}");
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Creditdays() async {
    debugPrint("calling initially get credit days");
    try {
      final response = await _repository.getCreditdays();
      creditdayslist.value = response;
      debugPrint("calling  get credit days${creditdayslist.value}");
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> getProducts() async {
    debugPrint(" Getting products...");
    try {
      final response = await _repository.getProducts();
      productList.value = response;

      if (productList.isNotEmpty) {
        products.value = productList.first;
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

    tonageController.value[index].text = "";
    currentDetails.value[index] = currentDetails.value[index].copyWith(
      tonnage: 0,
    );
  }

  Future<void> getProductTypes(int productId) async {
    debugPrint(" Getting product types for productId = $productId...");
    try {
      final response = await _repository
          .getProductTypes(productId.toString()); // List<order.ProductDetail>
      productTypeList.value = response; // ✅ types match now
      debugPrint(" productTypeList: ${productTypeList.length} items");
    } catch (e, s) {
      debugPrint(" getProductTypes -> $e");
      debugPrint(s.toString());
    }
  }

  LeadStatuselection(String va) {
    leadstatus.value = va;
  }

  dealerSelection(DealerModel model) {
    delearModel = model;
    dealerNameController.value.text = model.dealerName ?? "";
  }

  CreditdaysSelection(ModelCreditdays va) {
    creditdays.value = va;
  }

  PaymenttermSelection(ModelPaymentterms va) {
    paymentterm.value = va;
  }

  competitorSelection(CompetitorModel va) {
    selectedCompetitor.value = va;
  }

  addImages(va) {
    selectedImage.value = va;
  }

  removeMoreitem(int index) {
    print("remove");
    currentDetails.removeAt(index);
    quantityController.value.removeAt(index);
    singleRate.value..removeAt(index);
    totalRateAndAmount(OrderItemList);
  }

  deleteSelectedImage(int index) {
    selectedImage.removeAt(index);
  }

  ProductSelection(ProductModel va) {
    productId = va.productId;
    productName = va.productName;
    quantityController.value = [TextEditingController()];
    ;
    products.value = va;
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
    productTypeList.clear();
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
    calculateBalanceDealVolume();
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
    calculateBalanceDealVolume();
  }

  void singleTypeSelection(ProductDetail? va, int index) async {
    print("single ");
    productypes.value = va;
    if (ProductUtils.isDurashineOrStructura(
        products.value?.productCode ?? "")) {
      productType[index].text = va?.typeName ?? "";
    }

    currentDetails.value[index] = va!;
    currentDetails.value[index] = currentDetails.value[index].copyWith(
        quantity: double.tryParse(quantityController[index].value.text));
    getProductPrice(
        productypes.value?.productId, productypes.value?.productTypeId, index);
  }

  tonnageCalculation(String piece, int i) {
    final tonPerPiece = currentDetails[i].singleTon ?? 0;
    print("the data : $piece");
    if (piece.isNotEmpty) {
      final pieces = double.tryParse(piece) ?? 1;
      print("the dataaaa$pieces");

      final totalTonnage = pieces * tonPerPiece;
      tonageController[i].text = totalTonnage.toStringAsFixed(3);
      currentDetails[i] = currentDetails[i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: totalTonnage);
    } else {
      tonageController[i].text = tonPerPiece.toStringAsFixed(3);
      currentDetails[i] = currentDetails[i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: tonPerPiece);
    }
  }

  calculateBalanceDealVolume() {
    final dealVolume =
        double.tryParse(Viewinfluencervisit.value.totalDealVolume.toString()) ??
            0.0;

    final qty = double.tryParse(totalQuantity.value.toString()) ?? 0.0;

    balanceDealVolume.value = dealVolume - qty;
  }

  Future<void> getProductPrice(
      int? productId, int? producttypeid, int index) async {
    if (producttypeid == null) {
      debugPrint(" getProductPrice called with no productTypeId");
      return;
    }
    debugPrint(" Getting product price for productTypeId = $producttypeid...");
    try {
      final response = await _repository.DurashineProductPrice(
        productId?.toInt(),
        producttypeid.toInt(),
      );
      productprice.value = response;
      if (ProductUtils.isDurashineOrStructura(
          products.value?.productCode ?? "")) {
        tonageController.value[index].text =
            productprice.value.tonannage?.toString() ?? "";
        currentDetails.value[index] = currentDetails.value[index].copyWith(
            tonnage: productprice.value.tonannage,
            singleTon: productprice.value.tonannage);
        tonnageCalculation(
            currentDetails.value[index].quantity.toString(), index);
      }

      debugPrint(" productprice: $productprice");
    } catch (e, s) {
      debugPrint(" getProductPrice -> $e");
      debugPrint(s.toString());
    }
  }

  removeMoreitemDurashine(int index) {
    print("remove");
    currentDetails.removeAt(index);
    quantityController.value.removeAt(index);
    tonageController.value.removeAt(index);
    singleRate.value..removeAt(index);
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

  void gotoPreviewScreen() {
    if (!validateForms()) {
      AppDialog.showSnackBar(
        "Validation Error",
        "Please fill all required fields",
      );
      return;
    }

    if (leadstatus.value.toLowerCase() == "follow up") {
      DateTime parsedDate =
          DateFormat("dd/MM/yyyy").parse(FollowupdateController.value.text);
      String formattedDate = DateFormat("yyyy-MM-dd").format(parsedDate);
      model = LeadStatusFollowup(
        status: leadstatus.value,
        followUpDate: formattedDate,
        followUpReason: ReasonforchangeController.value.text,
      );
    } else if (leadstatus.value.toLowerCase() == "won") {
      OrderItemList.value.clear();
      OrderItemList.add(OrderItem(
        productId: productId,
        name: productName,
        totalTonnage: totalTonage.value,
        totalPieces: totalQuantity.value,
        totalQuantity: totalQuantity.value,
        balanceQuantity: balanceDealVolume.value,
        productDetails: currentDetails,
      ));
      isAdded = true;

      model = LeadStatusWon(
        wonVolume: totalQuantity.value,
        status: "Won",
        orderDetails: OrderDetails(
          dealerId: delearModel?.dealerId,
          dealername: delearModel?.dealerName.toString(),
          dealercode: delearModel?.dealerCode.toString(),
          paymentTermsId: paymentterm.value?.paymentTermsId,
          paymentterms: paymentterm.value?.paymentTermsName,
          creditDays: creditdays.value?.creditDay ?? "0",
          attachment: selectedImage,
          totalAmount: totalAmount.value,
          orderItems: OrderItemList.value,
        ),
      );
    } else {
      model = LeadStatusLost(
          status: "Lost",
          lostDetails: LostDetails(
              lostVolume: num.tryParse(lostvolume.text),
              lostToCompetitor: selectedCompetitor.value?.name ?? "",
              otherCompetitor: othercompetitor.value.text,
              reasonForLost: lostreason.text));
    }
    Get.toNamed(PreviewInfluencerVisitListOpenScreen.routeName);
  }

  bool validateForms() {
    bool isAdditionalFormValid = true;
    final status = leadstatus.value;

    final isTata =
        ProductUtils.isTataTisconOrWiron("${products.value?.productCode}");

    bool isForm2Valid = true;

    if (!isTata) {
      isForm2Valid = formKey2.currentState?.validate() == true;
    }

    if (status == "Follow up") {
      isAdditionalFormValid = formKeyFollowUp.currentState?.validate() ?? false;
    } else if (status == "lost") {
      isAdditionalFormValid = formKeyLost.currentState?.validate() ?? false;
    } else if (status == "Won") {
      final isOrderValid = formKeyWon.currentState?.validate() ?? false;

      isAdditionalFormValid = isOrderValid && isForm2Valid;
    }

    return isAdditionalFormValid;
  }

  void validateAndContinue() {
    bool isAdditionalFormValid = true;
    final status = leadstatus.value;
    debugPrint("status $status");
    final isTata =
        ProductUtils.isTataTisconOrWiron("${products.value?.productCode}");

    bool isForm2Valid = true;

    if (!isTata) {
      isForm2Valid = formKey2.currentState?.validate() == true;
    }
    if (status == "Follow up") {
      // Stock taking
      isAdditionalFormValid = formKeyFollowUp.currentState?.validate() ?? false;
    } else if (status == "lost") {
      // Stock taking
      isAdditionalFormValid = formKeyLost.currentState?.validate() ?? false;
    } else if (status == "Won") {
      // Casual
      final isOrderValid = formKeyWon.currentState?.validate() ?? false;
      final isTableValid = formKeyWon.currentState?.validate() ?? false;
      print("$isOrderValid$isTableValid");
      isAdditionalFormValid = isOrderValid && isForm2Valid;
    }
    if (isAdditionalFormValid) {
      updateInfluencer();
    } else {
      AppDialog.showSnackBar(
        "Validation Error",
        "Please fill all required fields",
      );
    }
  }

  Future<void> updateInfluencer() async {
    try {
      if (!isBusy.value) {
        isBusy.value = true;
        final response =
            await _repository.updateVisitDealer(model: model, id: selecetdId);
        if (response.data1) {
          if (Get.isRegistered<InfluencerVisitListController>()) {
            Get.delete<InfluencerVisitListController>(); // Remove old instancee
          }
          Get.toNamed(InfluencerVisitScreen.routeName);
          AppDialog.showToast("  Created SuccessFully ");
        } else {
          AppDialog.showToast(response.data2);
        }
      }
    } catch (e) {
      AppDialog.showToast(e.toString());
    } finally {
      isBusy.value = false;
    }
  }
}
