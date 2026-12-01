// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
      $splashPageRoute,
      $jobHomePageRoute,
      $searchPageRoute,
      $jobDetailPageRoute,
    ];

RouteBase get $splashPageRoute => GoRouteData.$route(
      path: '/',
      factory: $SplashPageRoute._fromState,
    );

mixin $SplashPageRoute on GoRouteData {
  static SplashPageRoute _fromState(GoRouterState state) =>
      const SplashPageRoute();

  @override
  String get location => GoRouteData.$location(
        '/',
      );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $jobHomePageRoute => GoRouteData.$route(
      path: '/home',
      factory: $JobHomePageRoute._fromState,
    );

mixin $JobHomePageRoute on GoRouteData {
  static JobHomePageRoute _fromState(GoRouterState state) =>
      const JobHomePageRoute();

  @override
  String get location => GoRouteData.$location(
        '/home',
      );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $searchPageRoute => GoRouteData.$route(
      path: '/search',
      factory: $SearchPageRoute._fromState,
    );

mixin $SearchPageRoute on GoRouteData {
  static SearchPageRoute _fromState(GoRouterState state) =>
      const SearchPageRoute();

  @override
  String get location => GoRouteData.$location(
        '/search',
      );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $jobDetailPageRoute => GoRouteData.$route(
      path: '/job/:jobId',
      factory: $JobDetailPageRoute._fromState,
    );

mixin $JobDetailPageRoute on GoRouteData {
  static JobDetailPageRoute _fromState(GoRouterState state) =>
      JobDetailPageRoute(
        jobId: state.pathParameters['jobId']!,
      );

  JobDetailPageRoute get _self => this as JobDetailPageRoute;

  @override
  String get location => GoRouteData.$location(
        '/job/${Uri.encodeComponent(_self.jobId)}',
      );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
