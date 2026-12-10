import 'package:go_router/go_router.dart';
import 'package:manfaa_app/core/routing/route_paths.dart';

class AppRouter {
  AppRouter._();

  static GoRouter create() {
    return GoRouter(
      initialLocation: RoutePaths.splash,
      routes: [GoRoute(path: RoutePaths.splash, name: RoutePaths.splashName)],
    );
  }
}
