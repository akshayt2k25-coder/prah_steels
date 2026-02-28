import 'dart:io';
import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:http/io_client.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:prabhusteels/core/constants/api_urls.dart';
import 'package:prabhusteels/core/utils/app_config.dart';
import 'package:prabhusteels/core/utils/app_dialogue.dart';
import 'package:prabhusteels/core/utils/app_exceptions.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:http_interceptor/http/intercepted_client.dart';
import 'package:http_interceptor/http_interceptor.dart' as customHttp;
import 'package:prabhusteels/core/utils/shared_preferences_data_provider.dart';
import 'package:prabhusteels/common_features/auth/controller/login_controller.dart';

class ApiBaseHelper {
  ApiBaseHelper._internal();
  static final ApiBaseHelper _instance = ApiBaseHelper._internal();
  factory ApiBaseHelper() => _instance;

  String get _baseUrl => Variables.chooseType == "Dealer"
      ? "${AppConfig.baseUrl}/dealer"
      : AppConfig.baseUrl;

  final Map<String, String> _headers = AppConfig.headers;
  final Map<String, String> _headersMultipart = AppConfig.headersMultipart;

  late final InterceptedClient _client = InterceptedClient.build(
    interceptors: [CsmApiInterceptor()],
    retryPolicy: ExpiredTokenRetryPolicy(),
    requestTimeout: const Duration(seconds: 30),
    client: IOClient(
      HttpClient()
        ..badCertificateCallback =
            (X509Certificate cert, String host, int port) => true,
    ),
  );

  // -------- GET ----------
  Future<dynamic> get(
    String url, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final mergedHeaders = {..._headers, if (headers != null) ...headers};
    final uri =
        Uri.parse('$_baseUrl$url').replace(queryParameters: queryParameters);
    debugPrint('The url get here $uri');
    // debugPrint('📡 GET → $uri');
    try {
      final response = await _client.get(uri, headers: mergedHeaders);
      return _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on TimeoutException {
      throw FetchDataTimeOutException('Connection timeout.');
    }
  }

  // -------- POST ----------
  Future<dynamic> post(
    String url, {
    Map<String, dynamic> body = const {},
    Map<String, String>? headers,
  }) async {
    final mergedHeaders = {..._headers, if (headers != null) ...headers};
    final uri = Uri.parse('$_baseUrl$url');
    debugPrint('The url post here $uri');
    //debugPrint('📡 POST → $uri');
    debugPrint('Body: ${jsonEncode(body)}');

    try {
      final response = await _client.post(
        uri,
        body: jsonEncode(body),
        headers: mergedHeaders,
      );
       debugPrint('Bodysssssssss: ${response.body}');
      return _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on TimeoutException {
      throw FetchDataTimeOutException('Connection timeout.');
    }
  }

  // -------- PATCH ----------
  Future<dynamic> patch(
    String url, {
    Map<String, dynamic> body = const {},
    Map<String, String>? headers,
  }) async {
    final mergedHeaders = {..._headers, if (headers != null) ...headers};
    final uri = Uri.parse('$_baseUrl$url');

    try {
      final response = await _client.patch(
        uri,
        body: jsonEncode(body),
        headers: mergedHeaders,
      );
      return _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on TimeoutException {
      throw FetchDataTimeOutException('Connection timeout.');
    }
  }

  // -------- PUT ----------
  Future<dynamic> put(
    String url, {
    Map<String, dynamic> body = const {},
    Map<String, String>? headers,
  }) async {
    final mergedHeaders = {..._headers, if (headers != null) ...headers};
    final uri = Uri.parse('$_baseUrl$url');

    try {
      final response = await _client.put(
        uri,
        body: jsonEncode(body),
        headers: mergedHeaders,
      );
      return _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on TimeoutException {
      throw FetchDataTimeOutException('Connection timeout.');
    }
  }

  // -------- DELETE ----------
  Future<dynamic> delete(
    String url, {
    Map<String, String>? headers,
  }) async {
    final mergedHeaders = {..._headers, if (headers != null) ...headers};
    final uri = Uri.parse('$_baseUrl$url');

    try {
      final response = await _client.delete(uri, headers: mergedHeaders);
      return _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on TimeoutException {
      throw FetchDataTimeOutException('Connection timeout.');
    }
  }

  // -------- MULTIPART ----------
  Future<dynamic> postMultipart(
    String url, {
    Map<String, String>? body,
    Map<String, String>? headers,
    required String key,
    String file = '',
    List<String> files = const [],
    bool isPut = false,
    String? baseUrl,
  }) async {
    final uri = Uri.parse((baseUrl ?? _baseUrl) + url);
    final mergedHeaders = {
      ..._headersMultipart,
      if (headers != null) ...headers
    };

    var request = customHttp.MultipartRequest(
      isPut
          ? customHttp.HttpMethod.PUT.asString
          : customHttp.HttpMethod.POST.asString,
      uri,
    );

    request.headers.addAll(mergedHeaders);
    if (body != null) request.fields.addAll(body);

    if (file.isNotEmpty) {
      request.files.add(await customHttp.MultipartFile.fromPath(key, file));
    }

    for (int i = 0; i < files.length; i++) {
      request.files.add(
        await customHttp.MultipartFile.fromPath(
          '$key[$i]', // 👈 IMPORTANT
          files[i],
        ),
      );
    }
    final streamedResponse = await _client.send(request);
    final response = await customHttp.Response.fromStream(streamedResponse);

    return _returnResponse(response);
  }

  // -------- RESPONSE HANDLER ----------
  dynamic _returnResponse(customHttp.Response response) {
    debugPrint(
        '🔹 ${response.request?.url}\nStatus: ${response.statusCode}\nBody: ${response.body}');
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body);
      case 204:
        return null;
      case 400:
        throw BadRequestException(response.body);
      case 401:
        throw UnauthorisedException(response.body);
      case 403:
        throw UnauthorisedException('Forbidden');
      case 404:
        throw NotFoundException('Not Found');
      case 422:
        AppDialog.showToast(responseBody["message"], isError: true);
        throw FetchDataException(response.body);
      case 500:
      default:
        throw FetchDataException(
            'Server error: ${response.statusCode}\n${response.body}');
    }
  }
}

class CsmApiInterceptor implements customHttp.InterceptorContract {
  @override
  Future<customHttp.BaseRequest> interceptRequest(
      {required customHttp.BaseRequest request}) async {
    final prefs = SharedPreferencesDataProvider();
    final token = await prefs.getAccessToken();
    debugPrint("auth token: $token");
    if (token.isNotEmpty) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    print(token);
    request.headers['Content-Type'] = 'application/json';
    return request;
  }

  @override
  Future<customHttp.BaseResponse> interceptResponse(
      {required customHttp.BaseResponse response}) async {
    return response;
  }

  @override
  Future<bool> shouldInterceptRequest() async => true;

  @override
  Future<bool> shouldInterceptResponse() async => true;
}

class ExpiredTokenRetryPolicy extends customHttp.RetryPolicy {
  @override
  int get maxRetryAttempts => 2;

  @override
  Future<bool> shouldAttemptRetryOnResponse(
      customHttp.BaseResponse response) async {
    if (response.statusCode == 401 &&
        !response.request!.url.toString().contains(ApiConstants.login)) {
      log("Retrying request...");
      // call refresh api
      try {
        // late final _preferences = SharedPreferencesDataProvider();
        // String refreshToken = await _preferences.getRefreshToken();
        // final headers = AppConfig.headers;
        // var uri = Uri.parse(AppConfig.baseUrl + ApiConstants.refreshToken);
        // final response = await flutter_http.post(uri,
        //     headers: headers,
        //     body: jsonEncode({'random_string': refreshToken}));
        // log(response.statusCode.toString());
        // log(response.body);
        // if (response.statusCode == 200) {
        //   var responseJson = json.decode(response.body.toString());

        //   if (responseJson.containsKey('statusCode') &&
        //       responseJson['statusCode'] == 401) {
        if (!Get.isRegistered<LoginController>()) {
          Get.create(() => LoginController());
        }
        Get.find<LoginController>().logout();
        return false;
        // }
        //   if (!responseJson.containsKey('token')) {
        //     return false;
        //   }
        //   String accessToken = responseJson['token'];
        //   //String refreshToken = responseJson['data']['refresh'];

        //   _preferences.saveAccessToken(accessToken);
        //   // _preferences.saveRefreshToken(refreshToken);
        //   log("token saved");
        //   return true;
        // // } else {
        //   print('logout from expired token');
        //   if (!Get.isRegistered<AuthController>()) {
        //     Get.create(() => AuthController());
        //   }
        //   Get.find<AuthController>().logout();
        //   Fluttertoast.showToast(
        //       msg: "Session expired! Please login.",
        //       toastLength: Toast.LENGTH_LONG,
        //       gravity: ToastGravity.BOTTOM,
        //       timeInSecForIosWeb: 1,
        //       backgroundColor: Colors.black,
        //       textColor: Colors.white,
        //       fontSize: 16.0);
        //   return false;
        // }
      } on SocketException {
        log("Error");
        if (!Get.isRegistered<LoginController>()) {
          Get.create(() => LoginController());
        }
        Get.find<LoginController>().logout();
        Fluttertoast.showToast(
            msg: "Session expired! Please login.",
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.black,
            textColor: Colors.white,
            fontSize: 16.0);
        return false;
      } catch (_) {
        log("Error: ${_.toString()}");
        if (!Get.isRegistered<LoginController>()) {
          Get.create(() => LoginController());
        }
        Get.find<LoginController>().logout();
        Fluttertoast.showToast(
            msg: "Session expired! Please login.",
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.black,
            textColor: Colors.white,
            fontSize: 16.0);
        return false;
      }
    }
    return false;
  }
}
// class ApiBaseHelper {
//   String get _baseUrl => Variables.chooseType == "Dealer"
//       ? "${AppConfig.baseUrl}/dealer"
//       : AppConfig.baseUrl;

//   final Map<String, String> _headers = AppConfig.headers;
//   final Map<String, String> _headersMultipart = AppConfig.headersMultipart;
//   late dynamic http;

//   ApiBaseHelper() {
//     http = customHttp.InterceptedClient.build(
//         interceptors: [
//           CsmApiInterceptor(),
//         ],
//         retryPolicy: ExpiredTokenRetryPolicy(),
//         requestTimeout: const Duration(seconds: 10));
//   }

//   Future<InterceptedClient> createIoClient() async {
//     // Create a custom SecurityContext
//     SecurityContext context = SecurityContext();

//     // Create the HttpClient with badCertificateCallback
//     final httpClient = HttpClient(context: context)
//       ..badCertificateCallback =
//           (X509Certificate cert, String host, int port) => true;

//     return InterceptedClient.build(
//       client: IOClient(httpClient),
//       interceptors: [CsmApiInterceptor()],
//       retryPolicy: ExpiredTokenRetryPolicy(),
//     );
//   }

//   Future<dynamic> get(
//     String url, {
//     Map<String, String>? headers,
//     Map<String, String>? queryParameters,
//   }) async {
//     dynamic responseJson;
//     try {
//       if (headers != null) {
//         headers.addAll(_headers);
//       }
//       var uri =
//           Uri.parse(_baseUrl + url).replace(queryParameters: queryParameters);
//       debugPrint("the url is get here $uri");
//       final client = await createIoClient();
//       // Perform the GET request using the IOClient
//       final response = await client.get(uri, headers: headers);
//       // final response = await http.get(uri, headers: headers); //original
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       throw FetchDataException('No Internet connection');
//     } on TimeoutException {
//       throw FetchDataTimeOutException('Connection timeout.');
//     }
//     return responseJson;
//   }

//   Future<dynamic> post(String url,
//       {Map<String, dynamic> body = const {},
//       Map<String, String>? headers}) async {
//     dynamic responseJson;
//     try {
//       if (headers != null) {
//         headers.addAll(_headers);
//       }
//       var uri = Uri.parse(_baseUrl + url);
//       debugPrint("the url is post here $uri$body");
//       final client = await createIoClient();
//       final response = await client
//           .post(uri, body: jsonEncode(body), headers: headers)
//           .timeout(Duration(seconds: 30));
//       // final response = await http
//       //     .post(uri, body: jsonEncode(body), headers: headers) //actual
//       //     .timeout(Duration(seconds: 30));
//       debugPrint("$body");
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       throw FetchDataException('No Internet connection');
//     } on TimeoutException {
//       throw FetchDataTimeOutException('Connection timeout.');
//     }
//     return responseJson;
//   }

//   Future<dynamic> patch(String url,
//       {Map<String, dynamic> body = const {},
//       Map<String, String>? headers}) async {
//     dynamic responseJson;
//     try {
//       if (headers != null) {
//         headers.addAll(_headers);
//       }
//       var uri = Uri.parse(_baseUrl + url);
//       final client = await createIoClient();
//       final response = await client
//           .patch(uri, body: jsonEncode(body), headers: headers)
//           .timeout(Duration(seconds: 30));
//       // final response =
//       //     await http.patch(uri, body: jsonEncode(body), headers: headers);
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       throw FetchDataException('No Internet connection');
//     } on TimeoutException {
//       throw FetchDataTimeOutException('Connection timeout.');
//     }
//     return responseJson;
//   }

//   Future<dynamic> postMultipart(String url,
//       {Map<String, String>? body,
//       Map<String, String>? headers,
//       required String key,
//       String file = '',
//       List<String> files = const [],
//       bool isPut = false,
//       String? baseUrl}) async {
//     dynamic responseJson;
//     try {
//       var uri = Uri.parse((baseUrl ?? _baseUrl) + url);

//       var request = customHttp.MultipartRequest(
//         isPut
//             ? customHttp.HttpMethod.PUT.asString
//             : customHttp.HttpMethod.POST.asString,
//         uri,
//       );

//       if (headers != null) {
//         headers.addAll(_headersMultipart);
//         request.headers.addAll(headers);
//       }
//       if (body != null) {
//         request.fields.addAll(body);
//       }

//       if (file.isNotEmpty) {
//         request.files.add(await customHttp.MultipartFile.fromPath(key, file));
//       }

//       if (files.isNotEmpty) {
//         for (var element in files) {
//           request.files
//               .add(await customHttp.MultipartFile.fromPath("$key[]", element));
//           debugPrint(element);
//         }
//       }
//       debugPrint("the request${request.files.toString()}");
//       final client = await createIoClient();
//       final streamedResponse = await client.send(request);

//       // final streamedResponse = await http.send(request);//orginal
//       final response = await customHttp.Response.fromStream(streamedResponse);
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       throw FetchDataException('No Internet connection');
//     } on TimeoutException {
//       throw FetchDataTimeOutException('Connection timeout.');
//     }
//     return responseJson;
//   }

//   Future<dynamic> put(String url,
//       {Map<String, dynamic> body = const {},
//       Map<String, String> header = const {}}) async {
//     dynamic responseJson;
//     try {
//       header.addAll(_headers);
//       var uri = Uri.parse(_baseUrl + url);
//       final client = await createIoClient();
//       final response =
//           await client.put(uri, body: jsonEncode(body), headers: header);
//       //final response = await http.put(uri, body: jsonEncode(body), headers: header);
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       throw FetchDataException('No Internet connection');
//     } on TimeoutException {
//       throw FetchDataTimeOutException('Connection timeout.');
//     }
//     return responseJson;
//   }

//   Future<dynamic> delete(String url,
//       {Map<String, String> header = const {}}) async {
//     dynamic responseJson;
//     try {
//       header.addAll(_headers);
//       var uri = Uri.parse(_baseUrl + url);
//       final client = await createIoClient();
//       final response = await client.delete(uri, headers: header);
//       // final response = await http.delete(uri, headers: header);
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       throw FetchDataException('No Internet connection');
//     } on TimeoutException {
//       throw FetchDataTimeOutException('Connection timeout.');
//     }
//     return responseJson;
//   }
// }

// dynamic _returnResponse(response) {
//   debugPrint(
//       "${response.request.url.toString()}\n${response.request.headers.toString()}\n\n${response.statusCode}\n${response.body}"); // \n${response.request.body.toString()}
//   switch (response.statusCode) {
//     case 200:
//     case 201:
//     case 204:
//     case 400:
//     case 403:
//     case 404:
//     case 422:
//       return json.decode(response.body.toString());
//     case 401:
//       throw UnauthorisedException(
//           json.decode(response.body.toString())['message'] ??
//               response.body.toString());
//     case 500:
//     default:
//       throw FetchDataException(
//           'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
//   }
// }

// class CsmApiInterceptor implements customHttp.InterceptorContract {
//   @override
//   Future<customHttp.BaseRequest> interceptRequest(
//       {required customHttp.BaseRequest request}) async {
//     var preferences = SharedPreferencesDataProvider();

//     String token = await preferences.getAccessToken();
//     debugPrint('auth token: $token');

//     if (token.isNotEmpty) {
//       request.headers["Authorization"] = "Bearer $token";
//     }
//     request.headers['Content-Type'] = 'application/json';
//     return request;
//   }

//   @override
//   Future<customHttp.BaseResponse> interceptResponse(
//       {required customHttp.BaseResponse response}) async {
//     return response;
//   }

//   @override
//   Future<bool> shouldInterceptRequest() {
//     return Future.value(true);
//   }

//   @override
//   Future<bool> shouldInterceptResponse() {
//     return Future.value(true);
//   }
// }

// class ExpiredTokenRetryPolicy extends customHttp.RetryPolicy {
// //   @override
// //   int get maxRetryAttempts => 2;

// //   @override
// //   Future<bool> shouldAttemptRetryOnResponse(
// //       customHttp.BaseResponse response) async {
// //     if (response.statusCode == 401 &&
// //         !response.request!.url.toString().contains(ApiConstants.login) &&
// //         !response.request!.url.toString().contains(ApiConstants.logout)) {
// //       log("Retrying request...");
// //       // call refresh api
// //       try {
// //         late final _preferences = SharedPreferencesDataProvider();
// //         String refreshToken = await _preferences.getRefreshToken();
// //         final headers = AppConfig.headers;
// //         var uri = Uri.parse(AppConfig.baseUrl + ApiConstants.refreshToken);
// //         final response = await flutter_http.post(uri,
// //             headers: headers,
// //             body: jsonEncode({'random_string': refreshToken}));
// //         log(response.statusCode.toString());
// //         log(response.body);
// //         if (response.statusCode == 200) {
// //           var responseJson = json.decode(response.body.toString());

// //           if (responseJson.containsKey('statusCode') &&
// //               responseJson['statusCode'] == 401) {
// //             if (!Get.isRegistered<AuthController>()) {
// //               Get.create(() => AuthController());
// //             }
// //             Get.find<AuthController>().logout();
// //             return false;
// //           }

// //           if (!responseJson.containsKey('token')) {
// //             return false;
// //           }
// //           String accessToken = responseJson['token'];
// //           //String refreshToken = responseJson['data']['refresh'];

// //           _preferences.saveAccessToken(accessToken);
// //           // _preferences.saveRefreshToken(refreshToken);
// //           log("token saved");
// //           return true;
// //         } else {
// //           debugPrint ('logout from expired token');
// //           if (!Get.isRegistered<AuthController>()) {
// //             Get.create(() => AuthController());
// //           }
// //           Get.find<AuthController>().logout();
// //           Fluttertoast.showToast(
// //               msg: "Session expired! Please login.",
// //               toastLength: Toast.LENGTH_LONG,
// //               gravity: ToastGravity.BOTTOM,
// //               timeInSecForIosWeb: 1,
// //               backgroundColor: Colors.black,
// //               textColor: Colors.white,
// //               fontSize: 16.0);
// //           return false;
// //         }
// //       } on SocketException {
// //         log("Error");
// //         if (!Get.isRegistered<AuthController>()) {
// //           Get.create(() => AuthController());
// //         }
// //         Get.find<AuthController>().logout();
// //         Fluttertoast.showToast(
// //             msg: "Session expired! Please login.",
// //             toastLength: Toast.LENGTH_LONG,
// //             gravity: ToastGravity.BOTTOM,
// //             timeInSecForIosWeb: 1,
// //             backgroundColor: Colors.black,
// //             textColor: Colors.white,
// //             fontSize: 16.0);
// //         return false;
// //       } catch (_) {
// //         log("Error: ${_.toString()}");
// //         if (!Get.isRegistered<AuthController>()) {
// //           Get.create(() => AuthController());
// //         }
// //         Get.find<AuthController>().logout();
// //         Fluttertoast.showToast(
// //             msg: "Session expired! Please login.",
// //             toastLength: Toast.LENGTH_LONG,
// //             gravity: ToastGravity.BOTTOM,
// //             timeInSecForIosWeb: 1,
// //             backgroundColor: Colors.black,
// //             textColor: Colors.white,
// //             fontSize: 16.0);
// //         return false;
// //       }
// //     }
// //     return false;
// //   }
// // }
// }
