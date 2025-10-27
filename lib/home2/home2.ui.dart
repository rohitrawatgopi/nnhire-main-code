import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/home2/home2.controller.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class Home2Screen extends StatelessWidget {
  Home2Screen({super.key});
  final Home2controller home2controller = Get.put(Home2controller());

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Set white status bar with dark icons

    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.white, // White background
        statusBarIconBrightness: Brightness.dark, // Dark icons
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Obx(() {
          if (home2controller.failureMessage.value.isNotEmpty) {
            return Center(child: Text(home2controller.failureMessage.value));
          }

          return WillPopScope(
            onWillPop: home2controller.handleBackPress,
            child: SafeArea(
              child: Stack(
                children: [
                  InAppWebView(
                    initialUrlRequest: URLRequest(
                      url: WebUri(home2controller.urls[0]),
                    ),
                    initialSettings: InAppWebViewSettings(
                      javaScriptEnabled: true,
                      cacheEnabled: true,
                      supportZoom: false,
                      builtInZoomControls: false,
                      displayZoomControls: false,
                      useWideViewPort: false,
                      loadWithOverviewMode: true,
                      textZoom: 100,
                    ),
                    onWebViewCreated: (controller) {
                      home2controller.controller2 = controller;
                      controller.addJavaScriptHandler(
                        handlerName: 'shareHandler',
                        callback: (args) async {
                          final data = args[0];
                          final title = data['title'] ?? '';
                          final text = data['text'] ?? '';
                          final url = data['url'] ?? '';
                          await Share.share('$title\n$text\n$url');
                        },
                      );
                    },
                    onLoadStart: (controller, url) {
                      home2controller.isLoading.value = true; // start loader
                    },
                    onLoadStop: (controller, url) async {
                      home2controller.isLoading.value = false; // stop loader
                      if (!home2controller.isInjected) {
                        await home2controller.injectToken();
                        await controller.loadUrl(
                          urlRequest: URLRequest(
                            url: WebUri(home2controller.urls[0]),
                          ),
                        );
                      }

                      await controller.evaluateJavascript(
                        source: """
                    if (navigator.share === undefined) {
                      navigator.share = (data) => {
                        window.flutter_inappwebview.callHandler('shareHandler', data);
                      };
                    }
                  """,
                      );
                    },
                    onUpdateVisitedHistory: (controller, url, isReload) {
                      final current = url?.toString() ?? "";
                      if (current == "https://nnhire.com" ||
                          current == "https://nnhire.com/") {
                        home2controller.logout();
                      }
                    },
                    onPageCommitVisible: (controller, url) async {
                      final current = url.toString();

                      if (current.startsWith(
                        "https://nnhire.com/candidate_dashboard/cand_savedjobs",
                      )) {
                        await home2controller.logout();
                        return;
                      }

                      if (!current.contains("nnhire.com")) {
                        await _launchURL(current);
                        await home2controller.controller2.goBack();
                        return;
                      }

                      if (current == "https://nnhire.com" ||
                          current == "https://nnhire.com/") {
                        await home2controller.logout();
                        return;
                      }
                    },
                  ),

                  // Loader
                  Obx(
                    () => home2controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
