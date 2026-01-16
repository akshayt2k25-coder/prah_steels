class AppConfig {
  //static const String baseUrl = 'https://13.232.65.165';
  //static const String imageBaseUrl = 'https://13.232.65.165/storage/app/';
  // static const String baseUrl = 'http://salesps.exacore.co.in/api/v1';
  //  static const String baseUrl = 'http://prabhusteels.exacore.co.in/api/v1';

  static const String baseUrl = 'http://103.160.232.32:80/api/v1';
  // //static const String baseUrl = 'http://logisteel.exacore.co.in/api/1';
  // static const String imageBaseUrl = 'https://claims.mygoal.biz/storage/app/';
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  static const Map<String, String> headersMultipart = {
    'Content-Type': 'application/x-www-form-urlencoded',
    'Accept': 'application/json',
  };
}
