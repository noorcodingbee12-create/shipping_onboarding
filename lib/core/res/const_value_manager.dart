
import '../../model/onbourding_screen_model.dart';
import 'asset_values_managers.dart';
import 'utils.dart';

class ConstValueManager {
  ConstValueManager._();

  static List<OnbourdingScreenModel> listPageModel = [
    OnbourdingScreenModel(
      image: AssetsValuesManager.car,
      title: Utils.onboardingTit1,
      description: Utils.onboardingDes1,
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.ship,
      title: Utils.onboardingTit2,
      description: Utils.onboardingDes2,
    ),
    OnbourdingScreenModel(
      image: AssetsValuesManager.map,
      title: Utils.onboardingTit3,
      description: Utils.onboardingDes3,
    ),
  ];
}