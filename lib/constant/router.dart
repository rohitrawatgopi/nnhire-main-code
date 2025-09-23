import 'package:go_router/go_router.dart';
import 'package:nn_hire_main/delfeature/splash.dart';
import 'package:nn_hire_main/feature/auth/ui/singup.dart';
import 'package:nn_hire_main/feature/home/ui/home.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/signup', builder: (context, state) => SignupScreen()),
    GoRoute(path: '/login', builder: (context, state) => SignupScreen()),
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(
      path: '/home',
      builder: (context, state) {
        // Safe check for state.extra

        return HomeScreen();
      },
    ),
  ],
);
