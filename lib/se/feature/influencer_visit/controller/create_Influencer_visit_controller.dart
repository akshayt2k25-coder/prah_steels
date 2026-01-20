import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/product_calculation.dart';
import 'package:prabhusteels/core/widgets/dealer_name_search.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_dealer.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_district.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_createorder.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_creditdays.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_productprice.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_paymentterm.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_leadtype.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_purposeofvisit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_leadstatus.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_typeofinfluencer.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_influencervisit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitopen.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitlost.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitwon.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/model/model_createinfluencervisitfollowup.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/preview_influencer_visit_controller.dart';

class CreateInfluencerVisit_Controller extends GetxController {
  late final _repository = Repository();
  int? productId;
  int? productTypeId;
  String? productName;
  int? leadId;
  bool isAdded = false;
  var isReadOnly = false.obs;
  var isAiGenerated = false.obs;
  var typeOfVisit = "".obs;
  final GlobalKey<ProductTypeSectorState> productTypeState =
      GlobalKey<ProductTypeSectorState>();
  final formKey = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKeyWon = GlobalKey<FormState>();
  final formKeyLost = GlobalKey<FormState>();
  final formKeyFollowUp = GlobalKey<FormState>();
  var totalTonage = 0.0.obs;
  final selectedImage = <String>[].obs;
  final newOrderValues = <String>[].obs;
  RxString steelUsedError = "".obs;
  final orderOptionsList = [
    "JSW",
    "VIZAG",
    "SAIL",
    "SYAM STEEL",
    "JSPL",
    "METCON",
    "AGNI",
    "PKD LOCAL",
    "GOA LOCAL",
    "TATA",
    "Others"
  ];

  var Typeofinfluencer = Rxn<ModelTypeofInfluencer>();
  var typeOfInfluencerList = <ModelTypeofInfluencer>[].obs;

  var leadtype = Rxn<ModelLeadType>();
  var leadTypeList = <ModelLeadType>[].obs;

  var district = Rxn<ModelDistrict>();
  var districtList = <ModelDistrict>[].obs;

  var purposeofVisit = Rxn<ModelPurposeofvisit>();
  var purposeOfVisitList = <ModelPurposeofvisit>[].obs;

  var leadstatus = Rxn<ModelLeadstatus>();
  var leadStatusList = <ModelLeadstatus>[].obs;

  DealerModel? delearModel = DealerModel();

  var products = Rxn<ProductModel>();
  var productList = <ProductModel>[].obs;

  var productypes = Rxn<ProductDetail>();
  var productTypeList = <ProductDetail>[].obs;

  var currentDetails = <ProductDetail>[ProductDetail()].obs;

  var paymentterm = Rxn<ModelPaymentterms>();
  var paymentTermList = <ModelPaymentterms>[].obs;

  var creditdays = Rxn<ModelCreditdays>();
  var creditDaysList = <ModelCreditdays>[].obs;

  var selectedCompetitor = Rxn<CompetitorModel>();
  var competitorList = <CompetitorModel>[].obs;

  var OrderItemList = <OrderItem>[].obs;
  var productprice = Rxn<ModelProductprice>();
  var tonageController = <TextEditingController>[TextEditingController()].obs;
  var dealerNameController = TextEditingController().obs;

  TextEditingController InfluencerNameController = TextEditingController();
  TextEditingController PhoneController = TextEditingController();
  RxList<TextEditingController> productType = [TextEditingController()].obs;
  TextEditingController PlaceController = TextEditingController();
  TextEditingController CurrentRunnigProjectController =
      TextEditingController();
  TextEditingController UpcomingProjectController = TextEditingController();
  TextEditingController TotaldealVolumeContoller = TextEditingController();

  TextEditingController SteelNameController = TextEditingController();

  RxList<TextEditingController> quantityController =
      <TextEditingController>[TextEditingController()].obs;
  RxList<TextEditingController> singleRate =
      <TextEditingController>[TextEditingController()].obs;

  var FollowupdateController = TextEditingController().obs;
  var ReasonforchangeController = TextEditingController().obs;

  TextEditingController lostvolume = TextEditingController();
  TextEditingController lostcompetitor = TextEditingController();
  TextEditingController lostreason = TextEditingController();
  var quantityTypeList = <String>[].obs;
  var totalAmount = 0.0.obs;
  var totalQuantity = 0.0.obs;
  var balanceDealVolume = 0.0.obs;

  var selectedQuantityType = "".obs;
  var errorNewOrder = false.obs;

  var otherCompetitor = TextEditingController().obs;
  var lostVolume = TextEditingController().obs;
  var lostCompitotor = TextEditingController().obs;
  var reason = TextEditingController().obs;

  @override
  void onInit() {
    super.onInit();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    getTypeOfInfluencer();
    getPurposeOfVisit();
    getDistrict();
    getLeadType();
    getLeadStatus();
    getPaymentTerms();
    getCreditDays();
    getProducts();
    getProductTypes();
    getCompetitor();
  }

  bool validateNewOrderSelection() {
    if (newOrderValues.isEmpty) {
      errorNewOrder.value = true;
      return false;
    }
    errorNewOrder.value = false;
    return true;
  }

  void getDistrict() async {
    debugPrint("Fetching district list...");
    try {
      final response = await _repository.getDistrict();
      districtList.value = response;
    } catch (e) {
      debugPrint("Error fetching district list: $e");
    }
  }

  Future<void> getTypeOfInfluencer() async => _fetchData(
        debugLabel: "Fetching influencer types",
        fetchFn: _repository.getinfluencertype,
        onSuccess: (data) => typeOfInfluencerList.value = data,
      );

  Future<void> getPurposeOfVisit() async => _fetchData(
        debugLabel: "Fetching purpose of visit",
        fetchFn: _repository.getPurposeofvisit,
        onSuccess: (data) => purposeOfVisitList.value = data,
      );

  Future<void> getLeadType() async => _fetchData(
        debugLabel: "Fetching lead types",
        fetchFn: _repository.getleadtype,
        onSuccess: (data) => leadTypeList.value = data,
      );

  Future<void> getLeadStatus() async => _fetchData(
        debugLabel: "Fetching lead status",
        fetchFn: _repository.getleadstatus,
        onSuccess: (data) => leadStatusList.value = data,
      );

  Future<void> getPaymentTerms() async => _fetchData(
        debugLabel: "Fetching payment terms",
        fetchFn: _repository.getPaymentterms,
        onSuccess: (data) => paymentTermList.value = data,
      );

  Future<void> getCreditDays() async => _fetchData(
        debugLabel: "Fetching credit days",
        fetchFn: _repository.getCreditdays,
        onSuccess: (data) => creditDaysList.value = data,
      );
  Future<void> getCompetitor({String? searchKey}) async => _fetchData(
        debugLabel: "Fetching competitors",
        fetchFn: () => _repository.getCompetitor(),
        onSuccess: (data) => competitorList.value = data,
      );

  getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await _repository.getProducts();
      productList.value = response;
      if (productList.isNotEmpty) {
        products.value = productList[0];
        productId = products.value?.productId;
        getProductTypes();
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> getProductTypes() async {
    if (productId == null) {
      debugPrint("⚠️ Cannot fetch product types — productId is null");
      return;
    }
    await _fetchData(
      debugLabel: "Fetching product types",
      fetchFn: () => _repository.getProductTypes(productId.toString()),
      onSuccess: (data) => productTypeList.value = data,
    );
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

  TypeofInfluencerSelection(ModelTypeofInfluencer va) {
    Typeofinfluencer.value = va;
  }

  PurposevisitSelection(ModelPurposeofvisit va) {
    purposeofVisit.value = va;
  }

  DistrictSelection(ModelDistrict va) {
    district.value = va;
  }

  LeadtypeSelection(ModelLeadType va) {
    leadtype.value = va;
  }

  LeadStatuselection(ModelLeadstatus va) {
    leadstatus.value = va;
  }

  PaymenttermSelection(ModelPaymentterms va) {
    if (va.paymentTermsId != paymentterm.value?.paymentTermsId) {
      paymentterm.value = va;
      quantityController.value = [TextEditingController()];
      tonageController.value = [TextEditingController()];
      singleRate.value = [TextEditingController()];
      productType.value = [TextEditingController()];

      currentDetails.value = [ProductDetail()];
      totalQuantity.value = 0;
      totalAmount.value = 0;
      totalTonage.value = 0;
      currentDetails.refresh();
      OrderItemList.refresh();
    }
  }

  CreditdaysSelection(ModelCreditdays va) {
    creditdays.value = va;
  }

  ProductSelection(ProductModel va) {
    if (va.productId != products.value?.productId) {
      productId = va.productId;
      productName = va.productName;
      products.value = va;
      getProductTypes();
      productypes.value = null;
      quantityController.value = [TextEditingController()];
      productTypeState.currentState?.clearList();
      productType.value = [TextEditingController()];
      singleRate.value = [TextEditingController()];
      tonageController.value = [TextEditingController()];
      totalQuantity.value = 0;
      totalTonage.value = 0;
      totalAmount.value = 0;
      selectedQuantityType.value = "";
      currentDetails([ProductDetail()]);
      OrderItemList.value.clear();
      productTypeList.clear();
    }
  }

  competitorSelection(CompetitorModel va) {
    selectedCompetitor.value = va;
  }

  dealerSelection(DealerModel model) {
    delearModel = model;
    dealerNameController.value.text = model.dealerName ?? "";
  }

  addImages(va) {
    selectedImage.value = va;
  }

  deleteSelectedImage(int index) {
    selectedImage.removeAt(index);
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
    double total = 0;
    double totalquantity = 0;
    if (orderItems.isEmpty == true) {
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

      totalAmount.value = total;
      totalQuantity.value = totalquantity;
    } else {
      debugPrint("----- OrderItemList Details -----");
      for (OrderItem orderItem in orderItems) {
        if (orderItem.productDetails != null) {
          for (ProductDetail productDetail in orderItem.productDetails!) {
            final type = productDetail.typeName ?? 'Unknown';
            final quantity = productDetail.quantity ?? 0;
            final rate = productDetail.rate ?? 0;

            debugPrint("Type: $type, Quantity: $quantity, Rate: $rate");
            total += rate * quantity;
            totalquantity += quantity;
          }
        }
      }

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
  // totalRateAndAmountDurashine(List<OrderItem> orderItems) {
  //   debugPrint("calling order items :${orderItems.isEmpty}");
  //   double total = 0.0;
  //   double totalquantity = 0.0;
  //   double tonnage = 0.0;
  //   if (orderItems.isEmpty) {
  //     debugPrint(
  //         "calling current details length :${currentDetails.length.toString()}");
  //     for (var i = 0; i < currentDetails.length; i++) {
  //       total +=
  //           (currentDetails[i].rate ?? 0) * (currentDetails[i].tonnage ?? 0);
  //       debugPrint("total: $total");
  //       totalquantity += currentDetails[i].quantity ?? 0;
  //       tonnage += (currentDetails[i].tonnage ?? 0)
  //           ;
  //     }
  //     totalAmount.value = total;

  //     totalQuantity.value = totalquantity;
  //     totalTonage.value = tonnage;
  //     debugPrint("total tonage: ${totalTonage.value}");
  //     debugPrint("count: ${totalQuantity.value}");
  //   } else {
  //     for (OrderItem orderItem in orderItems) {
  //       if (orderItem.productDetails != null) {
  //         for (ProductDetail productDetail in orderItem.productDetails!) {
  //           total += productDetail.rate ?? 0 * (productDetail.quantity ?? 0);
  //           totalquantity += productDetail.quantity ?? 0;
  //           tonnage +=
  //               productDetail.tonnage ?? 0 * (productDetail.quantity ?? 0);
  //         }
  //       }
  //     }
  //     totalAmount.value = total;
  //     totalQuantity.value = totalquantity;
  //     totalTonage.value = tonnage;
  //     calculateBalanceDealVolume();
  //   }
  // }

  calculateBalanceDealVolume() {
    balanceDealVolume.value =
        (double.tryParse(TotaldealVolumeContoller.value.toString()) ?? 0) -
            (double.tryParse(totalQuantity.value.toString()) ?? 0);

    print("the balance Deal Volume : ${balanceDealVolume.value}");
  }

  removeMoreitem(int index) {
    print("remove");
    currentDetails.removeAt(index);
    quantityController.value.removeAt(index);
    singleRate.value..removeAt(index);
    totalRateAndAmount(OrderItemList);
  }

  tonnageCalculation(String piece, int i) {
    final tonPerPiece = currentDetails[i].singleTon ?? 0;
    print("the dataaaa$piece");
    if (piece.isNotEmpty) {
      final pieces = double.tryParse(piece) ?? 1;
      print("the dataaaa$pieces");

      final totalTonnage = pieces * tonPerPiece;
      tonageController[i].text = totalTonnage.toStringAsFixed(4);
      currentDetails[i] = currentDetails[i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: totalTonnage);
    } else {
      tonageController[i].text = tonPerPiece.toStringAsFixed(4);
      currentDetails[i] = currentDetails[i].copyWith(
          pieces: num.tryParse(piece),
          quantity: num.tryParse(piece),
          tonnage: tonPerPiece);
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

  void singleTypeSelection(ProductDetail? va, int index) async {
    productypes.value = va;
    if (ProductUtils.isDurashineOrStructura(
        products.value?.productCode ?? "")) {
      productType[index].text = va?.typeName ?? "";
    }

    currentDetails.value[index] = va!;
    currentDetails.value[index] = currentDetails.value[index].copyWith(
        quantity: double.tryParse(quantityController[index].value.text));

    await getProductPrice(productId, productypes.value?.productTypeId, index);
  }

  clearType(int index) {
    productypes.value = null;
    productType[index].text = "";
    productprice.value = null;
    tonageController.value[index].text = "";
    currentDetails.value[index] = currentDetails.value[index].copyWith(
      tonnage: 0,
    );
  }

  clearProductItemsAndCalculation() {
    currentDetails.clear();
  }

  void validateAndContinue() {
    // 1. Validate main form
    final isMainFormValid = formKey.currentState?.validate() ?? false;

    // 2. Validate "Steel Used"
    steelUsedError.value = "";
    if (newOrderValues.isEmpty) {
      steelUsedError.value = "Please select at least one Steel Used option";
    }

    // If main form or steel selection is invalid, stop here
    if (!isMainFormValid || steelUsedError.value.isNotEmpty) {
      AppDialog.showSnackBar(
        "Error",
        steelUsedError.value.isNotEmpty
            ? "Please fill all required fields"
            : "Please fill all required fields",
      );
      return;
    }

    bool isAdditionalFormValid = true;
    final isTata =
        ProductUtils.isTataTisconOrWiron(products.value?.productCode ?? "");
    bool isForm2Valid = true;
    if (!isTata) {
      isForm2Valid = formKey2.currentState?.validate() == true;
    }

    final status = leadstatus.value?.status;

    if (status == "Open") {
      // We already validated newOrderValues above, so just use that flag if you want:
      if (newOrderValues.isEmpty) {
        errorNewOrder.value = true;
        isAdditionalFormValid = false;
      } else {
        errorNewOrder.value = false;
      }
      // validate extra form for "Open"
      isAdditionalFormValid =
          isAdditionalFormValid && (formKey.currentState?.validate() ?? false);
    } else if (status == "Follow up") {
      isAdditionalFormValid = formKeyFollowUp.currentState?.validate() ?? false;
    } else if (status == "lost") {
      isAdditionalFormValid = formKeyLost.currentState?.validate() ?? false;
    } else if (status == "Won") {
      final isOrderValid = formKeyWon.currentState?.validate() ?? false;
      final isTableValid = formKey1.currentState?.validate() ?? false;
      isAdditionalFormValid = isOrderValid && isTableValid && isForm2Valid;
    }

    if (isMainFormValid &&
        steelUsedError.value.isEmpty &&
        isAdditionalFormValid) {
      Continuecontroller();
    } else {
      AppDialog.showSnackBar(
        "Error",
        "Please fill all required fields",
      );
    }
  }

  Continuecontroller() {
    if (Get.isRegistered<PreviewCreateInfluencerController>()) {
      Get.delete<PreviewCreateInfluencerController>();
    }

    if (leadstatus.value?.status == "Open") {
      var model = ModelCreateInfluencerVisitOpen(
          influencerName: InfluencerNameController.text,
          phone: PhoneController.text,
          place: PlaceController.text,
          influencerType: Typeofinfluencer.value?.name,
          visitType: typeOfVisit.value,
          purpose: purposeofVisit.value?.purpose,
          districtId: district.value?.districtId,
          districtName: district.value?.districtName,
          leadType: leadtype.value?.type,
          currentProject: CurrentRunnigProjectController.text,
          upcomingProject: UpcomingProjectController.text,
          steelUsed: newOrderValues.value,
          otherSteels: SteelNameController.text ?? "",
          totalDealVolume: TotaldealVolumeContoller.text,
          status: "Opened");
      Get.toNamed(PreviewCreateInfluencerVisitScreen.routeName,
          arguments: {"type": "Open", "open": model});
    } else if (leadstatus.value?.status == "Follow Up") {
      Get.toNamed(PreviewCreateInfluencerVisitScreen.routeName, arguments: {
        "type": "Follow",
        "follow": ModelCreateInfluencerVisitFollowup(
            influencerName: InfluencerNameController.text,
            phone: PhoneController.text,
            place: PlaceController.text,
            influencerType: Typeofinfluencer.value?.name,
            visitType: typeOfVisit.value,
            purpose: purposeofVisit.value?.purpose,
            districtId: district.value?.districtId,
            districtName: district.value?.districtName,
            leadType: leadtype.value?.type,
            currentProject: CurrentRunnigProjectController.text,
            upcomingProject: UpcomingProjectController.text,
            steelUsed: newOrderValues.value,
            otherSteels: SteelNameController.text ?? "",
            totalDealVolume: TotaldealVolumeContoller.text,
            status: leadstatus.value?.status,
            followUpDate: FollowupdateController.value.text.isNotEmpty
                ? DateFormat("dd/MM/yyyy")
                    .parse(FollowupdateController.value.text)
                : null,
            followUpReason: ReasonforchangeController.value.text ?? "")
      });
    } else if (leadstatus.value?.status == "Won") {
      OrderItemList.value.clear();
      
      OrderItemList.add(OrderItem(
        productId: productId,
        name: products.value?.productName,
        productCode: products.value?.productCode,
        totalQuantity: totalQuantity.value,
        totalPieces: totalQuantity.value,
        balanceQuantity: balanceDealVolume.value,
        totalTonnage: totalTonage.value,
        productDetails: currentDetails,
      ));
      productypes.value = null;

      selectedQuantityType.value = "";
      productTypeState.currentState?.clearList();
      isAdded = true;

      debugPrint("${newOrderValues.value}");
      Get.toNamed(PreviewCreateInfluencerVisitScreen.routeName, arguments: {
        "type": "Won",
        "dealer": delearModel,
        "payment_type": paymentterm.value?.paymentTermsName,
        "quantity": totalQuantity.value.toString(),
        "won": ModelCreateInfluencerVisitWon(
          influencerName: InfluencerNameController.text,
          phone: PhoneController.text,
       
          place: PlaceController.text,
          influencerType: Typeofinfluencer.value?.name,
          visitType: typeOfVisit.value,
          purpose: purposeofVisit.value?.purpose,
          districtId: district.value?.districtId,
          districtName: district.value?.districtName,
          leadType: leadtype.value?.type,
          currentProject: CurrentRunnigProjectController.text,
          upcomingProject: UpcomingProjectController.text,
          steelUsed: newOrderValues.value,
          otherSteels: SteelNameController.text ?? "",
          totalDealVolume: TotaldealVolumeContoller.text,
          status: leadstatus.value?.status,
          wonVolume: totalQuantity.value,
          attachment: selectedImage,
          orderDetails: CreateInfluencerVisitOrderDetails(
            dealerId: delearModel?.dealerId,
            dealerFlagOrder: "0",
            paymentTermsId: paymentterm.value?.paymentTermsId,
            creditDays: creditdays.value?.creditDay,
            totalAmount: totalAmount.value,
            orderItems: OrderItemList.value,
          ),
        ),
      });
    } else if (leadstatus.value?.status == "Lost") {
      var model = ModelCreateInfluencerVisitLost(
          influencerName: InfluencerNameController.text,
          phone: PhoneController.text,
          place: PlaceController.text,
          influencerType: Typeofinfluencer.value?.name,
          visitType: typeOfVisit.value,
          purpose: purposeofVisit.value?.purpose,
          districtId: district.value?.districtId,
          districtName: district.value?.districtName,
          leadType: leadtype.value?.type,
          currentProject: CurrentRunnigProjectController.text,
          upcomingProject: UpcomingProjectController.text,
          steelUsed: newOrderValues.value,
          otherSteels: SteelNameController.text ?? "",
          totalDealVolume: TotaldealVolumeContoller.text,
          status: leadstatus.value?.status,
          lostDetails: CreateinfluencerLostDetails(
              lostVolume: double.tryParse(lostvolume.text),
              lostToCompetitor: selectedCompetitor.value?.name ?? "",
              otherCompetitor: otherCompetitor.value.text,
              reasonForLost: lostreason.value.text));
      debugPrint("${model}");
      Get.toNamed(PreviewCreateInfluencerVisitScreen.routeName, arguments: {
        "type": "Lost",
        "lost": model,
      });
    }
  }

  /// 🧩 Common reusable fetch handler
  Future<void> _fetchData<T>({
    required String debugLabel,
    required Future<T> Function() fetchFn,
    required void Function(T data) onSuccess,
  }) async {
    debugPrint(debugLabel);
    try {
      final response = await fetchFn();
      onSuccess(response);
      debugPrint("$debugLabel ✅ success");
    } catch (e) {
      debugPrint("$debugLabel ❌ failed: $e");
    }
  }
}
