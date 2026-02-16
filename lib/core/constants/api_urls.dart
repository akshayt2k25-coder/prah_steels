class ApiConstants {
  static String login = '/loginCommon';
  static String restePasswordApi = '/reset-password';
  static String notificationList = '/notificationList';
  static String changepassword = '/employee/update-password';
  static String getUser = '/employee';
  static String fcmTokenUpdateApi = '/updateFcmToken';
  static String fileUploadApi = '/fileUpload';

  static String targetachievement = '/target';
  static String dealers = '/dealers';
  static String products = '/products';

  static String orderType = '/order-types';
  static String paymentTerms = '/payment-terms';
  static String creditdays = '/credit-days';
  static String scheme = '/scheme?product_id=';
  static String productRate = '/product-rate?product_id=';
  static String productTypes = '/product-types';
  static String durashineproductprice = '/product-price';
  static String productprice = '/product-price/';
  static String calculateQuantityDetails = '/calculateQuantityDetails';
  static String vehicleTypeApi = '/getVehicleCategory';
  static String createOrder = '/orders';

  static String searchorder = '/orders/filter?search_key=';
  static String orderList = '/orders';
  static String vieworderlist = '/orders/';
  static String orderfilterapi = '/filter?search_key=';

  static String createLead = '/leads';
  static String customerType = '/customer-types';
  static String district = '/districts';
  static String route = '/route/';

  static String constructiontype = '/getConstructionTypes';
  static String typeofvisit = '/getTypeOfVisit';
  static String StageofConstruction = '/getStageOfConstruction';
  static String leadScore = '/getLeadScore';
  static String LeadSource = '/getLeadSource';
  static String LeadStatus = '/getLeadStatus';
  static String searchlead = '/leads/search?status=';
  static String leadList = '/leads';
  static String openList = '/leads/open-list';
  static String wonList = '/leads/won-list';
  static String lostList = '/leads/lost-list';
  static String viewlead = '/leads/';
  static String updatelead = '/leads/';

  static String listactivity = '/activities';
  static String viewactivity = '/activities/';

  static String todaytrip = '/route/todays-routes';
  static String todaytriplist = '/route/currentWeekRoutes';
  static String routeschedule = '/route/routeReschedule';
  static String todayrouteschedule = '/route/todaysRouteSchedule';
  static String changeroutestatus = '/route/changeRouteStatus';

  static String punchin = '/attendance/punch-in';
  static String punchout = '/attendance/punch-out';
  static String getattendance = '/attendance/today';
  static String getattendancesummary = '/attendance/summary';

  static String travelmethod = '/travel-method-new';
  static String entryleave = '/attendance/entryLeave';
  static String leavetype = '/attendance/LeaveType';
  static String leaveentry = '/leave';
  static String leavedetails = '/leave/';
  static String adddayentry = '/day-expense';
  static String adddaysummary = '/expenseSummary';
  static String updateclaim = '/leave/claim/';

  static String areasalesofficer = '/get-aso-by-dealer?dealer_id=';
  static String purposeofvisit = '/dealer-visit-purpose';
  static String typeofitem = '/dealer-activity-item';
  static String brand = '/brands';
  static String comtetitor = '/lost-to-competitor';
  static String leadtype = '/get-lead-type';
  static String leadstatus = '/get-influencer-status';
  static String typeofinfluencer = '/get-type-of-influencer';

  static String dealercustomerType = '/dealer-visit-customer-types';
  static String dealervisitlist = '/dealer-visit-listing';
  static String viewdealerlist = '/dealer-visits/';
  static String dealerVisitDetails = '/dealer-visits';

  static String influencervisitsearch = '/influencer/search?search=';
  static String influencervisitlist = '/influencer-visit-listing';
  static String influencervisitlistByStatus = '/influencer/';
  static String viewinfluencerlist = '/influencer-visit-details/';

  static String createinfluencer = '/create-influencer-visit';
  static String updateinfluencer = '/update-influencer-visit/';
  static String dealerVisitCreate = '/dealer-visit/create';

  //Aso
  static String dealerorderlist = '/dealerOrderList';
  static String dealerOrderDetails = '/dealerOrderDetails/';
  static String sendforapprovals = '/orders/send-for-approval/';
  static String dealerOrderstausupdate = '/dealerOrderStatusUpdate/';
  static String outstandingpaymentlist = '/orders/dealer/outstanding-payments/';
  static String outstandingpaymentdetailedscreen =
      '/orders/dealer/view-outstanding-payment/';
  static String outstandingpaymentaddcommitement =
      '/orders/dealer/outstanding-payment/';
  static String stock = '/stock-details';
  static String stockinsight = '/stock/stock-insights?';
  static String stockViewApi = '/stock/product-stock/';

//Dsm
  static String salesReportApi = '/report/sereport';
  static String salesReportSalesExecutiveApi = '/report/sales-executive';
  static String orderreport = '/report/order-report-listing';
  static String orderreportdetailedforindividual = '/report/sales-executive';
  static String leadReportdetailedforindividual = '/report/lead-report-listing';
  static String activityreport = '/report/activity-report-listing';
  static String activityreportdetailedforindividual =
      '/report/sales-executive/';

//sm
  static String routereportemployee = '/employees/filter';
  static String routereport = '/report/routes-report';
  static String routereportdetails = '/report/routes-details/';
  static String manageorderapprovals = '/orders/order-approval-list';
  static String manageorderapprovalsdetailedview = '/orders/order-approval/';
  static String manageorderStatusUpdateApi = '/dealerOrderStatusUpdate/';
  static String targetApi = '/target';
  static String salesoverview_salesandleadsummary =
      '/report/totalSalesLeadsSummary';
  static String salesoverview_filtersalesandleadsummary =
      '/report/filteredLeadsSummary';

  //excelexport
  static String excelexport_totalsalesquantity = '/report/sales-report?';
  static String excelexport_totalleadgenerated = '/report/leads-report?';

  static String salesoverview_outstandingpayment = '/report/totalOPCollection';
  static String salesoverview_targetacheivement =
      '/target/getTotalTargetsAchievements';
  static String salesoverview_totalstockinsight = '/stock/getTotalStocks';
  static String salesoverview_totalcreditnote = '/orders/getTotalCreditNotes';
  static String salesoverview_region = '/getRegions';
  static String salesoverview_totalsalesperfomace = '/getTotalSalesPerformance';
  static String salesoverview_highestandlowest_sellingproduct =
      '/highest-lowest-selling-items';
  static String salesoverview_customerperfomace =
      '/getMostLeastPurchaseCustomer';

  static String salesoverview_excelexport_totaloutstandingpayment = '/exportOP';
  static String
      salesoverview_excelexport_totalcollectionaganistoutstandingpayment =
      '/exportTotalOP';
  static String salesoverview_excelexport_targetacheivement_uniqueleads =
      '/unique-leads';
  static String salesoverview_excelexport_targetacheivement_influencervisit =
      '/influencer-visits';
  static String salesoverview_excelexport_targetacheivement_ashiyana =
      '/aashiyana-orders';
  static String salesoverview_excelexport_targetacheivement_product =
      '/tiscon-orders';
  static String salesoverview_excelexport_dealervisit = '/dealer-visits';
  static String salesoverview_excelexport_influencervisit =
      '/influencer-visit-details';
  static String salesoverview_excelexport_totalcreditnotes =
      '/export-credit-notes';

  //dealer
  static String dealerappallorderlist = '/orders';
  static String dealerappviewoderlist = '/orders/';
  static String dealeroutstandingpaymentlist = '/orders/outstanding-payments?';
  static String dealeroutstandingpaymentdetails =
      '/orders/outstanding-payments/';
  static String creditnotelist = '/credit-notes';
  static String creditnotedetailedview = '/credit-notes/';
  static String DownloadViewcreditnote = '/getCreditNoteForInvoice';
  static String Invoicelayout = '/invoice-layout';
  static String profileApi = '/profile';
  static String monthlyTransactionApi = '/orders/monthly-transaction';
  static String dealertarget = '/orders/monthly-targets';
  static String dealerRequestorderlist = '/orders/order-request-list';
  static String dealrerStatusUpdateApi = '/orders/order-request/';
  static String paymentHistoryList = '/payment-history';
  static String viewpaymentHistory = '/payment-history/';
  static String ledger = '/ledger/downloadNew';
  static String support = '/support';
  static get markNotificationRead => null;
}
