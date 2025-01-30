import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/local_db/local_db_helper.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/utils/navigation/navigation.dart';

Future logoutHelper() async {
  await DatabaseHelper.instance.deleteOutletDatabase();
  // AppSharedPreference.clear();
  AppSharedPreference.clearAllExceptRlId();
  Get.offAllNamed(Routes.login);
  selectedTab.value = 0;
}
