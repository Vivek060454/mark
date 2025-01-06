import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/navigation/navigation.dart';

class SplashController extends GetxController {
  void openScreen() async {
    // AppSharedPreference.setIsOneTimeLoaded('No');

    await Future.delayed(
      const Duration(seconds: 2),
    );
    AppSharedPreference.jwtToken != null ? Get.offAllNamed(Routes.bottomNavigationScreen) : Get.offAndToNamed(Routes.login);
  }
}
