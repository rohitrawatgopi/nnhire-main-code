import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:nn_hire_main/feature/auth/ui/login.dart';
import 'package:nn_hire_main/feature/auth/ui/singup.dart';
import 'package:nn_hire_main/home2/home2.ui.dart';
import 'package:nn_hire_main/splash/splash.dart';

class AppRoutes {
  static const String initial = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';

  static List<GetPage> pages = [
    GetPage(name: initial, page: () => SplashScreen()),

    GetPage(name: signup, page: () => SignupScreen()),
    GetPage(name: login, page: () => LoginScreen()),
    GetPage(name: home, page: () => Home2Screen()),
  ];
}
