import 'package:flutter/material.dart';
import 'package:review1/view/unknown/unknown_route.dart';
import '../../view/login/screen/login_screen.dart';
import '../../view/on_boarding/screen/onboarding_page_screen.dart‎.dart';

class RoutesManager {
  RoutesManager._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget page;

    if (settings.name == RoutesName.onbourding.routeName) {
      page = const OnbourdingScreen();
    }
    else if (settings.name == RoutesName.login.routeName) {
      page = const LoginScreen();
    }
    else {
      page = const UnknownRoute();
    }
    return MaterialPageRoute(builder: (context) => page, settings: settings,);
  }
}
enum RoutesName {
  onbourding("/"),
  login("/login");

  final String routeName;
  const RoutesName(this.routeName);
}