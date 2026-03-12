import 'dart:core';
import 'package:review1/core/res/asset_values_managers.dart';
import '../../model/onbourding_screen_model.dart';

class Utils {
  Utils._();
  static const String appName = "AirSprint";
  static const String onboardingTit1 = "Ship Your Parcel";
  static const String onboardingTit2 = "Ship International";
  static const String onboardingTit3 = "Track Your Parcel";
  static const String onboardingDes1 = "Experience smooth and completely stress-free shipping of your parcel";
  static const String onboardingDes2 = "Ship your parcel internationally with our reliable shipping service";
  static const String onboardingDes3 = "Stay informed about the parcel and get the real-time location";
  static const String skip = "skip";
  static const String continueText = "Continue";

  static List<OnbourdingScreenModel> onboardingList = [
    OnbourdingScreenModel(
      image: AssetsValuesManager.car,
      title: onboardingTit1,
      description: onboardingDes1 ,
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.ship,
      title: onboardingTit2,
      description: onboardingDes2,
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.map,
      title: onboardingTit3,
      description: onboardingDes3,
    ),
  ];
}