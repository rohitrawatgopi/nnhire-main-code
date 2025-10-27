import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/feature/home/controller/home.controller.dart';
import 'package:share_plus/share_plus.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeController homeController;

  @override
  void initState() {
    super.initState();
    homeController = Get.put(HomeController())..loadHomeScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: Obx(() {
          final state = homeController.state.value;

          if (state == HomeState.failure) {
            return Center(
              child: Text(
                homeController.failureMessage.value,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state == HomeState.loading || state == HomeState.webLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state == HomeState.webSuccess || state == HomeState.menuOpen) {
            return Padding(
              padding: const EdgeInsets.only(top: 16),
              child: InAppWebView(
                initialUrlRequest: URLRequest(
                  url: WebUri(homeController.urls[homeController.currentIndex]),
                ),
                initialSettings: InAppWebViewSettings(
                  supportZoom: false,
                  javaScriptEnabled: true,
                  cacheEnabled: true,
                ),
                onWebViewCreated: (controller) {
                  homeController.controller = controller;

                  // Add a JS handler for share events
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
                onLoadStop: (controller, url) async {
                  if (url.toString() != "https://nnhire.novanectar.in/") {
                    homeController.logout();
                    return;
                  }

                  if (!homeController.isInjected) {
                    await homeController.injectToken();
                    controller.loadUrl(
                      urlRequest: URLRequest(
                        url: WebUri(
                          homeController.urls[homeController.currentIndex],
                        ),
                      ),
                    );
                  }

                  // Inject JS to replace navigator.share if unsupported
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
              ),
            );
          }

          return const SizedBox.shrink();
        }),
      ),
    );
  }

  @override
  void dispose() {
    Get.delete<HomeController>();
    super.dispose();
  }
}
