import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:prabhusteels/Aso/repositoryaso.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';
import 'package:prabhusteels/core/widgets/error_message.dart';
import 'package:prabhusteels/Aso/features/stock_insight/model/model_stock.dart';
import 'package:prabhusteels/Se/feature/create_order/model/model_product.dart';

class StockinsightController extends GetxController {
  final AsoRepository _repository = AsoRepository();
  final Repository repository = Repository();

  RxList<ModelStock> stockinsight = <ModelStock>[].obs;
  var isBusy = false.obs;

  Rx<ProductModel> selectedProduct = ProductModel().obs;
  RxList<ProductModel> productsList = <ProductModel>[].obs;

  RxList<ProductType> productTypeList = ProductType.values.obs;

  String stockinsightdata = '';
  Position? position;

  @override
  void onInit() {
    _getArguments();
    getProducts();
    super.onInit();
  }

  void _getArguments() {
    debugPrint("calling");
    if (Get.arguments != null) {
      stockinsightdata = Get.arguments["product_id"];
      debugPrint("Received product ID: $stockinsightdata");
    }
  }

  Future<void> getProducts() async {
    debugPrint("calling initially get products");
    try {
      final response = await repository.getProducts();
      productsList.value = response;

      if (productsList.isNotEmpty) {
        selectedProduct.value = productsList.first;
        getstockinsight(selectedProduct.value.productCode ?? "", "");
      }
    } catch (e) {
      debugPrint("the error is $e");
    }
  }

  Future<void> getstockinsight(String productname, String searchkey) async {
    try {
      isBusy(true);
      debugPrint("calling stock insight");
      final response = await _repository.getstockinsight(
        productname: productname,
        searchkey: searchkey,
      );
      debugPrint(response.toString());
      stockinsight.value = response;
      debugPrint("calling stock insight response ${stockinsight.toString()}");
    } catch (e) {
      String errorMsg = ErrorUtils.extractErrorMessage(e.toString());
      AppDialog.showSnackBar('Error', errorMsg);
    } finally {
      isBusy(false);
    }
  }

  void selectProductType(ProductModel data) {
    selectedProduct.value = data;
    getstockinsight(data.productCode ?? "", "");
  }

  // Future<void> _getCurrentLocation() async {
  //   bool serviceEnabled;
  //   LocationPermission permission;
  //   // Check if location services are enabled
  //   serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   if (!serviceEnabled) {
  //     await Geolocator.openLocationSettings();
  //     // Location services are not enabled, don't continue
  //     return;
  //   }
  //   // Check for location permissions
  //   permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied) {
  //     permission = await Geolocator.requestPermission();
  //     if (permission == LocationPermission.denied) {
  //       // Permissions are denied, don't continue
  //       return;
  //     }
  //   }
  //   if (permission == LocationPermission.deniedForever) {
  //     // Permissions are denied forever, don't continue
  //     return;
  //   }
  //   // Get the current location
  //   position = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high);
  //   debugPrint(
  //       "lattitude : ${position?.latitude},Longitude : ${position?.longitude}");
  //   // _locationMessage =
  //   //     "Latitude: ${position?.latitude}, Longitude: ${position.longitude}";
  // }
}
