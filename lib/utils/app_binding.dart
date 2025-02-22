import 'package:get/get.dart';
import 'package:mark_app/helper/internet_helper_realtime_controller.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/module/authentication/controller/resgister_controller.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/home/controller/type_animation_controller.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';
import 'package:mark_app/module/splash/controller/splash_controller.dart';




class AppBidding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
    Get.put<MitController>(MitController());

    // Get.put<HomeController>(HomeController());


    Get.put<NetworkController>(NetworkController());
    Get.put<AuthController>(AuthController());
    Get.put<RegisterControllerController>(RegisterControllerController());
    Get.put<BottomNavController>(BottomNavController());
    Get.put<SelectLanguageAndAvatarController>(SelectLanguageAndAvatarController());
    Get.put<ProfileController>(ProfileController());
    Get.put<TypingController>(TypingController());
  }
}
