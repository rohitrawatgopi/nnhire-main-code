// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
// import 'package:go_router/go_router.dart';
// import 'package:nn_hire_main/features/home/cubit/home.cubit.dart';
// import 'package:nn_hire_main/features/home/cubit/home.state.dart';
// import 'package:nn_hire_main/utils/draw.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

//     final Map<String, String> drawerRoutes = {
//       "dashboard": "https://nnhire.novanectar.in/candidate_dashboard",
//       "find_jobs": "https://nnhire.novanectar.in/candidate_dashboard/Cand_job",
//       "my_applications":
//           "https://nnhire.novanectar.in/candidate_dashboard/cand_myapplication",
//       "saved_jobs":
//           "https://nnhire.novanectar.in/candidate_dashboard/cand_savedjobs",
//       "notifications":
//           "https://nnhire.novanectar.in/candidate_dashboard/notification",
//       "help_center":
//           "https://nnhire.novanectar.in/candidate_dashboard/cand_helpcenter",
//       "setting":
//           "https://nnhire.novanectar.in/candidate_dashboard/cand_settings",
//     };

//     return BlocProvider(
//       create: (_) => HomeCubit()..loadHomeScreen(),
//       child: BlocListener<HomeCubit, HomeState>(
//         listener: (context, state) {
//           if (state is LogoutState) {
//             context.go("/login");
//           }

//           if (state is MenuOpenState) {
//             scaffoldKey.currentState?.openDrawer();
//           }
//         },
//         child: BlocBuilder<HomeCubit, HomeState>(
//           buildWhen: (previous, current) => current is! MenuOpenState,
//           builder: (context, state) {
//             if (state is HomeFailure) {
//               return Scaffold(
//                 body: Center(
//                   child: Text(
//                     state.message,
//                     style: const TextStyle(color: Colors.red),
//                   ),
//                 ),
//               );
//             }

//             if (state is HomeLoading || state is WebLoadingState) {
//               return Scaffold(body: Center(child: CircularProgressIndicator()));
//             }

//             if (state is WebSuccessState) {
//               final cubit = context.read<HomeCubit>();
//               return Scaffold(
//                 key: scaffoldKey,
//                 drawer: CustomDrawer(
//                   onItemSelected: (key) =>
//                       cubit.openFromDrawer(key, drawerRoutes),
//                   onLogout: () => cubit.logout(),
//                 ),
//                 body: SafeArea(
//                   child: WillPopScope(
//                     onWillPop: () => cubit.handleBackPress(),
//                     child: InAppWebView(
//                       initialUrlRequest: URLRequest(
//                         url: WebUri(cubit.urls[cubit.currentIndex]),
//                       ),
//                       initialSettings: InAppWebViewSettings(
//                         supportZoom: false,
//                         javaScriptEnabled: true,
//                         cacheEnabled: true,
//                       ),
//                       onWebViewCreated: (controller) {
//                         cubit.controller = controller;
//                       },

//                       onLoadStop: (controller, url) async {
//                         if (url.toString() == "https://nnhire.novanectar.in/") {
//                           cubit.logout();
//                           return;
//                         }
//                         if (!cubit.isInjected) {
//                           await cubit.injectToken();
//                           controller.loadUrl(
//                             urlRequest: URLRequest(
//                               url: WebUri(cubit.urls[cubit.currentIndex]),
//                             ),
//                           );
//                         }
//                       },
//                     ),
//                   ),
//                 ),
//                 bottomNavigationBar: BottomNavigationBar(
//                   selectedItemColor: Colors.black,
//                   type: BottomNavigationBarType.fixed,
//                   currentIndex: cubit.currentIndex,
//                   onTap: cubit.changePage,
//                   items: const [
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.home),
//                       label: "Home",
//                     ),
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.search),
//                       label: "Find",
//                     ),
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.description),
//                       label: "Application",
//                     ),
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.menu),
//                       label: "Menu",
//                     ),
//                   ],
//                 ),
//               );
//             }

//             return const SizedBox.shrink();
//           },
//         ),
//       ),
//     );
//   }
// }
