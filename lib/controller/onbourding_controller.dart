import 'dart:async';
import 'package:flutter/material.dart';
import '../core/res/routes_manager.dart';
import '../core/res/const_value_manager.dart';

class OnboardingController {
  final BuildContext context;
  final PageController pageController = PageController(); // رجعنا الـ PageController
  int index = 0;

  late StreamController<int> _streamControllerNextPage;
  late Sink<int> sinkNextPage;
  late Stream<int> streamNextPage;

  OnboardingController({required this.context});

  void initStream() {
    _streamControllerNextPage = StreamController<int>.broadcast();
    sinkNextPage = _streamControllerNextPage.sink;
    streamNextPage = _streamControllerNextPage.stream;
  }
  void nextPage(BuildContext context) {
    if (index < ConstValueManager.listHomePageModel.length - 1) {
      index++;
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      sinkNextPage.add(index);
    } else {
      skipPage();
    }
  }

  void skipPage() {
    Navigator.pushReplacementNamed(context, RoutesName.login.routeName);
  }

  void disposeStream() {
    _streamControllerNextPage.close();
    pageController.dispose();
  }
}