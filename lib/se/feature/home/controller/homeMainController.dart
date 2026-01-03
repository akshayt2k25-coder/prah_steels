import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:prabhusteels/Aso/repositoryaso.dart';
import 'package:prabhusteels/Dsm/repositorydsm.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/Se/feature/se_routes/model/model_todayrouteschedule.dart';
import 'package:prabhusteels/Dsm/feature/se_sales_summary/model/model_dsm_sesales_summary.dart';
import 'package:prabhusteels/Dsm/feature/se_activity_summary/model/model_dsm_seactivity_summary.dart';
import 'package:prabhusteels/Dsm/feature/se_lead_summary/model/model_dsm_selead_summary.dart';
import 'package:prabhusteels/Dsm/feature/se_order_summary/model/model_dsm_seorder_summary.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/model/model_outstandingpayment.dart';
import 'package:prabhusteels/core/utils/app_enums.dart';

class Homemaincontroller extends GetxController {
  RxString selectedMonth = ''.obs;
  RxString selectedYear = ''.obs;
  var dataModelSeSaleSummary = Modeldsmsalessummary().obs;
  var dsmseorderreport = Modeldsmseorderreport().obs;
  var leadReportList = Modeldsmseleadreport().obs;
  var dsmseactivityreport = Modeldsmseactivityreport().obs;
  RxList<ModelAsooutstandingpayment> outstandingpaymentList =
      <ModelAsooutstandingpayment>[].obs;
  RxBool isLoading = false.obs;
    var productTypeList = ProductType.values.obs;
  var selecytedProduct = ProductType.tataTiscon.obs;


  // final List<String> dropdownItems = [
  //   "January",
  //   "February",
  //   "March",
  //   "April",
  //   "May",
  //   "June",
  //   "July",
  //   "August",
  //   "September",
  //   "October",
  //   "November",
  //   "December"
  // ];

  var userName = "".obs;
  var currentPalce = "".obs;
  late final _repository = Repository();
  late final _dsmrepository = DsmRepository();
  late final _asoRepository = AsoRepository();
  var todaytrip = Rxn<Modeltodayrouteschedule>();

  // var targetachievement = Rxn<ModelTargetAchievement>();
  // RxString selectedMonth = 'January'.obs;
  // var remainingquantity = "";
  // double achievementPercentage = 0.0;

  @override
  void onInit() {
    super.onInit();
    //getTargetAchievementlist("January");
    getCurrentLocation();
    gettodaytrip();
    if (Variables.chooseType == "DSM" ||
        Variables.chooseType == "SM" ||
        Variables.chooseType == "RSM") {
      updateDate();
      getSeReport();
      getdsmseordersummaryreport();
      getdsmseactivitysummaryreport();
      Dsmseleadsummaryreportge();
      getoutstandingpayment("null");
    }
  }
  selectProductType(ProductType value){
    selecytedProduct.value=value;
    Variables.selectedproduct=value;

  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      debugPrint("Location services are disabled.");
      return;
    }
    // Request permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever) {
        debugPrint("Location permissions are permanently denied.");
        return;
      }
    }
    // Get current position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    debugPrint("Latitude: ${position.latitude}, Longitude: ${position.longitude}");
    // Convert coordinates to address
    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );
    if (placemarks.isNotEmpty) {
      Placemark place = placemarks[0];
      currentPalce.value =
          "${place.locality}, ${place.administrativeArea}, ${place.country}";
    }
  }

  void gettodaytrip() async {
    debugPrint("calling today trip");
    try {
      final response = await _repository.Todayrouteschedule();
      todaytrip.value = response;
      debugPrint("calling today trip${todaytrip.value}");
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> getSeReport() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);

      final response = await _dsmrepository.getDsmsalessummaryReport(
          month: monthCount, year: selectedYear.value,
          productId: 1.toString());
      dataModelSeSaleSummary.value = response;
    } catch (e) {
      debugPrint("the error isHere$e");
    }
  }

  void updateDate() {
    final now = DateTime.now();
    selectedYear.value = now.year.toString();
    selectedMonth.value = DateFormat.MMMM().format(now);
  }

  String getMonthNumber(String monthName) {
    List<String> monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    return (monthNames.indexOf(monthName) + 1).toString();
  }

  Future<void> getdsmseordersummaryreport() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);

      final response = await _dsmrepository.Dsmseordersummaryreport(
          month: monthCount, year: selectedYear.value);
      dsmseorderreport.value = response;
      debugPrint("calling dsmse order summary report${dsmseorderreport.value}");
    } catch (e) {
      debugPrint("the error isHere$e");
    }
  }

  Future<void> Dsmseleadsummaryreportge() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);

      final response = await _dsmrepository.Dsmseleadsummaryreport(
          month: monthCount, year: selectedYear.value,
          productid: "1");
      leadReportList.value = response;
      debugPrint("calling dsmse order summary report${leadReportList.value}");
    } catch (e) {
      debugPrint("the error isHere$e");
    }
  }

  Future<void> getdsmseactivitysummaryreport() async {
    try {
      String monthCount = getMonthNumber(selectedMonth.value);
      final response = await _dsmrepository.Dsmseactivitysummaryreport(
          month: monthCount, year: selectedYear.value,productId: "1");
      dsmseactivityreport.value = response;
      debugPrint(
          "calling dsmse order summary report${dsmseactivityreport.value}");
    } catch (e) {
      debugPrint("the error isHere$e");
    }
  }

  Future<void> getoutstandingpayment(String? searchkey) async {
    try {
      isLoading.value = true;
      var response = await _asoRepository.getoutstandingpayment(
          searchkey: searchkey ?? "null");
      outstandingpaymentList.value = response; // initially show all
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // void getTargetAchievementlist(String va) async {
  //   try {
  //     debugPrint("calling TargetAchievement");
  //     selectedMonth.value = va;
  //     var response = await _repository.TargetAchievementget(va);
  //     debugPrint(response.toString());
  //     targetachievement.value = response;
  //     remainingquantity="";
  //     achievementPercentage=0;
  //     var targetquantity = int.tryParse(
  //             targetachievement.value!.targets![0].targetQuantity.toString()) ??
  //         0;
  //     var achievedquantity =
  //         int.tryParse(targetachievement.value!.achievedQuantity.toString()) ??
  //             0;
  //     remainingquantity = (targetquantity - achievedquantity).toString();
  //     if (targetquantity != 0) {
  //       achievementPercentage = (achievedquantity / targetquantity) * 100;
  //     }
  //     debugPrint("callingAchievement${targetachievement.toString()}");
  //     // if(response.data1) {
  //     //   user(response.data2);
  //     //   debugPrint("User updated: ${user.value}");
  //     // }
  //   } catch (_) {
  //   } finally {}
  // }
}
