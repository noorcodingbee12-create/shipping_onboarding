import 'package:flutter/material.dart';
import 'package:review1/core/res/assets_value_manager.dart';
import '../../model/on_boarding_model.dart';

class Utils {
  Utils._();

  // 1. المتغيرات النصية
  static const String appTitle = "AirSprint";
  static const String onboardingTitle1 = "Ship Your Parcel";
  static const String onboardingTitle2 = "Ship International";
  static const String onboardingTitle3 = "Track Your Parcel";
  static const String onboardingDes1 = "Experience smooth and completely stress-free shipping of your parcel";
  static const String onboardingDes2 = "Ship your parcel internationally with our reliable shipping service";
  static const String onboardingDes3 = "Stay informed about the parcel and get the real-time location";
  static const String skip = "skip";

  // 2. القائمة المعدلة عشان تمشي مع ديزاين دافيد والـ Model بتاعك
  static List<OnbourdingScreenModel> onboardingList = [
    OnbourdingScreenModel(
      image: AssetsValuesManager.car,
      title: onboardingTitle1,
      description: onboardingDes1, // استخدمنا description مباشرة عشان تطابق الموديل
      backgroundColor: const Color(0xff141924),
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.ship,
      title: onboardingTitle2,
      description: onboardingDes2,
      backgroundColor: const Color(0xff2196F3),
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.map,
      title: onboardingTitle3,
      description: onboardingDes3,
      backgroundColor: const Color(0xffFF9800),
    ),
  ];
}