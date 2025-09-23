import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/data/token.hive.dart';

enum HomeState {
  initial,
  loading,
  failure,
  webLoading,
  webSuccess,
  logout,
  menuOpen,
  pageChanged,
}

class HomeController extends GetxController {
  late InAppWebViewController controller;

  // Reactive variables
  final Rx<HomeState> state = HomeState.initial.obs;
  final RxString failureMessage = ''.obs;

  // Non-reactive variables (same as Bloc version)
  int currentIndex = 0;
  bool isInjected = false;

  String? token;
  String? userType;
  String? userJson;

  final List<String> urls = [
    "https://nnhire.novanectar.in/candidate_dashboard",
    "https://nnhire.novanectar.in/candidate_dashboard/Cand_job",
    "https://nnhire.novanectar.in/candidate_dashboard/cand_myapplication",
  ];

  void loadHomeScreen() async {
    state.value = HomeState.loading;

    token = AuthLocalService.getToken();
    userType = AuthLocalService.getUserType();
    userJson = AuthLocalService.getUserJson();

    if (token == null || userType == null || userJson == null) {
      failureMessage.value = "Please login again";
      state.value = HomeState.failure;
      return;
    }

    isInjected = false;
    state.value = HomeState.webSuccess;
  }

  Future<void> injectToken() async {
    if (isInjected) return;

    final safetoken = token!.replaceAll('"', '\\"');
    final safeUserType = userType!.replaceAll('"', '\\"');
    final safeUserJson = userJson!.replaceAll("'", "\\'");

    await controller.evaluateJavascript(
      source:
          '''
      localStorage.setItem("token", "$safetoken");
      localStorage.setItem("userType", "$safeUserType");
      localStorage.setItem("user", '$safeUserJson');
    ''',
    );

    isInjected = true;
  }

  void changePage(int index) {
    if (index == 3) {
      state.value = HomeState.menuOpen;
      return;
    }

    currentIndex = index;

    if (isInjected) {
      controller.loadUrl(
        urlRequest: URLRequest(url: WebUri(urls[currentIndex])),
      );
    }
    state.value = HomeState.webSuccess;
  }

  Future<void> openFromDrawer(String key, Map<String, String> routes) async {
    final url = routes[key];
    if (url != null && isInjected) {
      controller.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
    }
    // Don't change state here, let it remain webSuccess
  }

  Future<void> logout() async {
    await AuthLocalService.clearLoginData();
    await controller.clearCache();
    await CookieManager.instance().deleteAllCookies();
    state.value = HomeState.logout;
  }

  Future<bool> handleBackPress() async {
    if (await controller.canGoBack()) {
      await controller.goBack();
      return false;
    } else {
      return true;
    }
  }
}
