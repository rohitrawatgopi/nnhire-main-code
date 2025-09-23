import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/feature/home/controller/home.controller.dart';
import 'package:nn_hire_main/utils/draw.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeController homeController;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Worker? stateListener;

  @override
  void initState() {
    super.initState();
    homeController = Get.put(HomeController())..loadHomeScreen();

    // Setup listener after controller is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      stateListener = ever(homeController.state, (HomeState state) {
        if (!mounted) return;

        if (state == HomeState.logout) {
          Get.toNamed("/login");
        }

        if (state == HomeState.menuOpen) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && scaffoldKey.currentState != null) {
              scaffoldKey.currentState!.openDrawer();
              // Reset state after opening drawer
              homeController.state.value = HomeState.webSuccess;
            }
          });
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, String> drawerRoutes = {
      "dashboard": "https://nnhire.novanectar.in/candidate_dashboard",
      "find_jobs": "https://nnhire.novanectar.in/candidate_dashboard/Cand_job",
      "my_applications":
          "https://nnhire.novanectar.in/candidate_dashboard/cand_myapplication",
      "saved_jobs":
          "https://nnhire.novanectar.in/candidate_dashboard/cand_savedjobs",
      "notifications":
          "https://nnhire.novanectar.in/candidate_dashboard/notification",
      "help_center":
          "https://nnhire.novanectar.in/candidate_dashboard/cand_helpcenter",
      "setting":
          "https://nnhire.novanectar.in/candidate_dashboard/cand_settings",
    };

    return Obx(() {
      final state = homeController.state.value;

      if (state == HomeState.failure) {
        return Scaffold(
          body: Center(
            child: Text(
              homeController.failureMessage.value,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        );
      }

      if (state == HomeState.loading || state == HomeState.webLoading) {
        return Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      // Show scaffold for both webSuccess and menuOpen states
      if (state == HomeState.webSuccess || state == HomeState.menuOpen) {
        return Scaffold(
          key: scaffoldKey,
          drawer: CustomDrawer(
            onItemSelected: (key) =>
                homeController.openFromDrawer(key, drawerRoutes),
            onLogout: () => homeController.logout(),
          ),
          body: SafeArea(
            child: WillPopScope(
              onWillPop: () => homeController.handleBackPress(),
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
                },
                onLoadStop: (controller, url) async {
                  if (url.toString() == "https://nnhire.novanectar.in/") {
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
                },
              ),
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: Colors.black,
            type: BottomNavigationBarType.fixed,
            currentIndex: homeController.currentIndex,
            onTap: homeController.changePage,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.search), label: "Find"),
              BottomNavigationBarItem(
                icon: Icon(Icons.description),
                label: "Application",
              ),
              BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
            ],
          ),
        );
      }

      return const SizedBox.shrink();
    });
  }

  @override
  void dispose() {
    stateListener?.dispose();
    Get.delete<HomeController>();
    super.dispose();
  }
}
