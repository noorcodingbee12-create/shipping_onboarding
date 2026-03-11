import 'package:flutter/material.dart'; // ضروري عشان نستخدم Color
import '../../model/on_boarding_model.dart';
import 'assets_value_manager.dart';
import 'utils.dart'; // تأكدي إن ملف الـ utils معمول له import صح

class ConstValueManager {
  ConstValueManager._();

  static List<OnbourdingScreenModel> listHomePageModel = [
    OnbourdingScreenModel(
      image: AssetsValuesManager.car,
      title: Utils.onboardingTitle1, // عدلت الاسم لـ onboardingTitle1
      description: Utils.onboardingDes1, // عدلت الاسم لـ onboardingDes1
      backgroundColor: const Color(0xff141924), // لون الخلفية (كحلي)
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.ship,
      title: Utils.onboardingTitle2,
      description: Utils.onboardingDes2,
      backgroundColor: const Color(0xff2196F3), // لون الخلفية (أزرق)
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.map,
      title: Utils.onboardingTitle3,
      description: Utils.onboardingDes3,
      backgroundColor: const Color(0xffFF9800), // لون الخلفية (برتقالي)
    ),
  ];
}