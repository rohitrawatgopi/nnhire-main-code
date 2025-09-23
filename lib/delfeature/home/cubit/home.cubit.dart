// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
// import 'package:nn_hire_main/data/token.hive.dart';
// import 'package:nn_hire_main/features/home/cubit/home.state.dart';

// class HomeCubit extends Cubit<HomeState> {
//   HomeCubit() : super(HomeInitial());

//   late InAppWebViewController controller;
//   int currentIndex = 0;
//   bool isInjected = false;

//   String? token;
//   String? userType;
//   String? userJson;

//   final List<String> urls = [
//     "https://nnhire.novanectar.in/candidate_dashboard",
//     "https://nnhire.novanectar.in/candidate_dashboard/Cand_job",
//     "https://nnhire.novanectar.in/candidate_dashboard/cand_myapplication",
//   ];

//   void loadHomeScreen() async {
//     emit(HomeLoading());

//     token = AuthLocalService.getToken();
//     userType = AuthLocalService.getUserType();
//     userJson = AuthLocalService.getUserJson();

//     if (token == null || userType == null || userJson == null) {
//       emit(HomeFailure("Please login again"));
//       return;
//     }

//     isInjected = false;
//     emit(WebSuccessState());
//   }

//   Future<void> injectToken() async {
//     if (isInjected) return;

//     final safetoken = token!.replaceAll('"', '\\"');
//     final safeUserType = userType!.replaceAll('"', '\\"');
//     final safeUserJson = userJson!.replaceAll("'", "\\'");

//     await controller.evaluateJavascript(
//       source:
//           '''
//       localStorage.setItem("token", "$safetoken");
//       localStorage.setItem("userType", "$safeUserType");
//       localStorage.setItem("user", '$safeUserJson');
//     ''',
//     );

//     isInjected = true;
//   }

//   void changePage(int index) {
//     if (index == 3) {
//       emit(MenuOpenState());
//       return;
//     }

//     currentIndex = index;
//     if (isInjected) {
//       controller.loadUrl(
//         urlRequest: URLRequest(url: WebUri(urls[currentIndex])),
//       );

//       emit(WebSuccessState());
//     }
//   }

//   Future<void> openFromDrawer(String key, Map<String, String> routes) async {
//     final url = routes[key];
//     if (url != null && isInjected) {
//       controller.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
//     }
//   }

//   Future<void> logout() async {
//     await AuthLocalService.clearLoginData();
//     await controller.clearCache();
//     await CookieManager.instance().deleteAllCookies();
//     emit(LogoutState());
//   }

//   Future<bool> handleBackPress() async {
//     if (await controller.canGoBack()) {
//       await controller.goBack();
//       return false;
//     } else {
//       return true;
//     }
//   }
// }
