import 'package:pager/features/auth/auth.dart';
import 'package:pager/features/dashboard/dashboard.dart';

import 'shared.dart';

abstract final class AppRoutes {
  static const String authRoot = '/auth';
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String auth = login;
  static const String dashboard = '/dashboard';
}

GoRouter createRouter({required AuthBloc authBloc}) {
  return GoRouter(
    initialLocation: AppRoutes.dashboard,
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    routes: <GoRoute>[
      GoRoute(
        path: AppRoutes.authRoot,
        redirect: (_, GoRouterState state) => AppRoutes.login,
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (BuildContext context, GoRouterState state) =>
            const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (BuildContext context, GoRouterState state) =>
            const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (BuildContext context, GoRouterState state) =>
            const DashboardPage(),
      ),
    ],
    redirect: (_, GoRouterState state) {
      final String location = state.matchedLocation;
      final bool goingToAuthFlow =
          location == AppRoutes.authRoot ||
          location == AppRoutes.login ||
          location == AppRoutes.register;

      final AuthState authState = authBloc.state;

      if (authState is AuthAuthenticated) {
        if (goingToAuthFlow) {
          return AppRoutes.dashboard;
        }
        return null;
      }

      if (authState is AuthUnauthenticated || authState is AuthError) {
        if (!goingToAuthFlow) {
          return AppRoutes.login;
        }
        return null;
      }

      // While auth state is unresolved (initial/loading), keep requested route.
      return null;
    },
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
