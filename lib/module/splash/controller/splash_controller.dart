import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/navigation/navigation.dart';

class SplashController extends GetxController {
  void openScreen() async {
    await Future.delayed(const Duration(seconds: 2));
    AppSharedPreference.jwtToken != null && AppSharedPreference.getAllTabPassed == true
        ? Get.offAllNamed(Routes.bottomNavigationScreen)
        : AppSharedPreference.jwtToken != null && AppSharedPreference.getLanguagePassed != true
            ? Get.offAllNamed(Routes.progressStepScreen)
            : AppSharedPreference.jwtToken != null && AppSharedPreference.getAvatarPassed != true
                ? Get.offAllNamed(Routes.progressStepScreen)
                : AppSharedPreference.jwtToken != null && AppSharedPreference.getAllTabPassed != true
                    ? Get.offAndToNamed(Routes.welcomeSplashScreen)
                    : Get.offAndToNamed(Routes.login);
  }
}
