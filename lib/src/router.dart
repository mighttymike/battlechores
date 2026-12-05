import "package:battlechores/src/screens/splash_screen.dart";
import "package:go_router/go_router.dart";

class Routes {
  static const String splashScreen = "/";
}

final routes = GoRouter(
  initialLocation: Routes.splashScreen,
  routes: [
    GoRoute(path: Routes.splashScreen, builder: (context, state) => const SplashScreen()),
  ],
);
