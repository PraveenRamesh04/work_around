import 'dart:async';

import 'package:go_router/go_router.dart';

import '../../ui.dart';
import '../home/job_home_page.dart';
import '../job_detail/job_detail_page.dart';
import '../search/search_page.dart';
import '../splash/splash_page.dart';

part 'app_routes.g.dart';

RouterConfig<Object> appRouter() {
  return GoRouter(
    routes: $appRoutes,
    redirect: (BuildContext c, GoRouterState s) {
      return null;
    },
    debugLogDiagnostics: true,
  );
}

extension RouteUtil on String {
  String withFrom(String? redirect) {
    final String r = redirect != null ? '?from=$redirect' : '';
    return '$this$r';
  }
}

abstract class AppRouterData extends GoRouteData {
  const AppRouterData();

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    return null;
  }

  // ignore: unnecessary_overrides
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return buildWidget(context, state);
  }

  Widget buildWidget(BuildContext context, GoRouterState state) {
    throw UnimplementedError('Implement buildWidget');
  }
}

mixin DesktopContainerMixin on AppRouterData {
  // Override buildPage here to use a custom page transition for desktop layouts.
}

abstract class AuthenticatedRouteData extends AppRouterData {
  const AuthenticatedRouteData();
}

abstract class UnauthenticatedRouteData extends AppRouterData {
  const UnauthenticatedRouteData();
}

// ── Routes ────────────────────────────────────────────────────────────────────

/// Splash / brand screen — app entry point.
@TypedGoRoute<SplashPageRoute>(path: '/')
@immutable
class SplashPageRoute extends UnauthenticatedRouteData with $SplashPageRoute {
  const SplashPageRoute();

  @override
  Widget buildWidget(BuildContext context, GoRouterState state) {
    return const SplashPage();
  }
}

/// Job home — map / list toggle.
@TypedGoRoute<JobHomePageRoute>(path: '/home')
@immutable
class JobHomePageRoute extends UnauthenticatedRouteData with $JobHomePageRoute {
  const JobHomePageRoute();

  @override
  Widget buildWidget(BuildContext context, GoRouterState state) {
    return const JobHomePage();
  }
}

/// Search page — keyword search with debounce.
@TypedGoRoute<SearchPageRoute>(path: '/search')
@immutable
class SearchPageRoute extends UnauthenticatedRouteData with $SearchPageRoute {
  const SearchPageRoute();

  @override
  Widget buildWidget(BuildContext context, GoRouterState state) {
    return const SearchPage();
  }
}

/// Job detail page — full job info + Apply button.
@TypedGoRoute<JobDetailPageRoute>(path: '/job/:jobId')
@immutable
class JobDetailPageRoute extends UnauthenticatedRouteData
    with $JobDetailPageRoute {
  const JobDetailPageRoute({required this.jobId});

  final String jobId;

  @override
  Widget buildWidget(BuildContext context, GoRouterState state) {
    return JobDetailPage(jobId: jobId);
  }
}
