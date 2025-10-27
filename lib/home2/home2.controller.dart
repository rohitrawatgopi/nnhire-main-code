import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/data/token.hive.dart';

class Home2controller extends GetxController {
  late InAppWebViewController controller2;
  bool isInjected = false;

  RxString failureMessage = "".obs;
  RxString currentUrl = "".obs; // ✅ Track current URL
  RxBool isLoading = true.obs;

  String? token;
  String? userType;
  String? userJson;

  final List<String> urls = ["https://nnhire.com/candidate_dashboard/profile"];

  @override
  void onInit() {
    super.onInit();
    loadHomeScreen();
  }

  void loadHomeScreen() async {
    token = AuthLocalService.getToken();
    userType = AuthLocalService.getUserType();
    userJson = AuthLocalService.getUserJson();

    if (token == null || userType == null || userJson == null) {
      failureMessage.value = "Please login again";
      return;
    }

    isInjected = false;
  }

  Future<void> injectToken() async {
    if (isInjected) return;

    final safeToken = token!.replaceAll('"', '\\"');
    final safeUserType = userType!.replaceAll('"', '\\"');
    final safeUserJson = userJson!.replaceAll("'", "\\'");

    await controller2.evaluateJavascript(
      source:
          '''
        localStorage.setItem("token", "$safeToken");
        localStorage.setItem("userType", "$safeUserType");
        localStorage.setItem("user", '$safeUserJson');
      ''',
    );

    isInjected = true;
  }

  Future<void> logout() async {
    await AuthLocalService.clearLoginData();
    await controller2.clearCache();
    await CookieManager.instance().deleteAllCookies();
    Get.offAllNamed("/login");
  }

  Future<bool> handleBackPress() async {
    if (await controller2.canGoBack()) {
      await controller2.goBack();
      return false;
    } else {
      return true;
    }
  }
}
