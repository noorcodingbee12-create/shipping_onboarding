import 'package:flutter/material.dart';
import 'package:review1/view/login/screen/login_screen.dart';
import 'package:review1/view/splash/screen/splash_screen.dart';
import 'package:review1/view/unknown/unknown_routes.dart';
import '../../view/on_boarding/screen/onbourding_screen.dart';

class RouteManager {
  RouteManager._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget page;

    switch (settings.name) {
      case RoutesNames.splashScreen:
        page = const SplashScreen();
        break;
      case RoutesNames.onbourdingScreen:
        page = const OnbourdingScreen();
        break;
      case RoutesNames.loginScreen:
        page = const LoginScreen();
        break;

      default:
        page = const UnknownRoute();
    }

    return MaterialPageRoute(builder: (context) => page, settings: settings,
    );
  }
}

class RoutesNames {
  RoutesNames._();

  static const String splashScreen = "/";
  static const String onbourdingScreen = "/onbourding";
  static const String loginScreen = "/login";
}