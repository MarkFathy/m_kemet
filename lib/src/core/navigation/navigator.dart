import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';

class Go {
  Go._();

  static final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  static GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  static Future<T?> toNamed<T extends Object?>(
    NamedRoutes namedRoute, {
    Object? arguments,
  }) =>
      _navigatorKey.currentState?.pushNamed<T>(
        namedRoute.routeName,
        arguments: arguments,
      ) ??
      Future<T?>.value();

  static Future<T?> offNamed<T extends Object?, TO extends Object?>(
    NamedRoutes namedRoute, {
    Object? arguments,
    TO? result,
  }) =>
      _navigatorKey.currentState?.pushReplacementNamed<T, TO>(
        namedRoute.routeName,
        arguments: arguments,
        result: result,
      ) ??
      Future<T?>.value();

  static Future<T?> offAllNamed<T extends Object?>(
    NamedRoutes namedRoute, {
    Object? arguments,
  }) =>
      _navigatorKey.currentState?.pushNamedAndRemoveUntil<T>(
        namedRoute.routeName,
        (route) => false,
        arguments: arguments,
      ) ??
      Future<T?>.value();

  static void back<T extends Object?>([T? result]) {
    if (canPop) {
      _navigatorKey.currentState?.pop(result);
    }
  }

  static bool get canPop => _navigatorKey.currentState?.canPop() ?? false;
}
