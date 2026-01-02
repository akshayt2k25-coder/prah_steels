import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkService extends GetxService {
  final isOnline = false.obs;
  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() {
    super.onInit();

    _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) {
        isOnline.value = !results.contains(ConnectivityResult.none);
      },
    );
  }
}
