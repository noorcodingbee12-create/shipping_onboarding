import 'dart:async';
import 'package:flutter/material.dart';
import 'package:review1/model/onbourding_screen_model.dart';
import '../core/res/const_value_manager.dart';
import '../core/res/routes_manager.dart';


class OnbourdingPagesController {
  final BuildContext context;

  final PageController pageController = PageController();

  late StreamController<int> _streamControllerNextPage;
  late Sink<int> sinkNextPage;
  late Stream<int> streamNextPage;

  late OnbourdingScreenModel onbourdingScreenModel;

  int index = 0;

  OnbourdingPagesController({required this.context}) {
    onbourdingScreenModel = ConstValueManager.listPageModel[index];
  }

  void nextPage() {
    if (index < ConstValueManager.listPageModel.length - 1) {
      index++;
      pageController.jumpToPage(index);
      sinkNextPage.add(index);
      onbourdingScreenModel = ConstValueManager.listPageModel[index];
    } else {
      Navigator.pushNamed(context, RoutesNames.loginScreen);
    }
  }

  void skipPage() {
    Navigator.pushNamed(context, RoutesNames.loginScreen);
  }

  void initStream() {
    _streamControllerNextPage = StreamController<int>.broadcast();
    sinkNextPage = _streamControllerNextPage.sink;
    streamNextPage = _streamControllerNextPage.stream;
  }

  void disposeStream() {
    _streamControllerNextPage.close();
    pageController.dispose();
  }
}