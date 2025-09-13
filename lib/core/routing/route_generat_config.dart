import 'package:go_router/go_router.dart';
import 'package:meals_app/core/routing/app_routs.dart';
import 'package:meals_app/featiers/home/home_screen.dart';
import 'package:meals_app/featiers/on%20bording/screens/on_bording_screen.dart';

class RouteGeneratConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRouts.onBordingScreen,
    routes: [
      GoRoute(
        path: AppRouts.onBordingScreen,
        name: AppRouts.onBordingScreen,
        builder: (context, state) => OnBordingScreen(),
      ),
      GoRoute(
        path: AppRouts.homeScreen,
        name: AppRouts.homeScreen,
        builder: (context, state) => HomeScreen(),
      ),
    ],
  );
}
