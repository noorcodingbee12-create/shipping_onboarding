
import 'package:flutter/material.dart';
import 'package:review1/core/res/routes_manager.dart';

class AppNavigation {
  AppNavigation._();
  static void push(BuildContext context, {required RoutesName routesName}) =>
      Navigator.pushNamed(context, routesName as String);
}