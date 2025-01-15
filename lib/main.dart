import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mark_app/utils/app_binding.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:permission_handler/permission_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await _requestStoragePermission();
  runApp(const MarkApp());
}
Future<void> _requestStoragePermission() async {
  final status = await Permission.storage.request();

  if (status.isGranted) {
  } else if (status.isDenied) {
  } else if (status.isPermanentlyDenied) {
    openAppSettings();
  }
}
class MarkApp extends StatelessWidget {
  const MarkApp({super.key});

  @override
  Widget build(BuildContext context) {
    hideKeyboard(context);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: AppColors.black.withOpacity(0.18),
      systemNavigationBarColor: AppColors.transparent,
    ));
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return FlutterSizer(builder: (context, orientation, deviceType) {
      return GetMaterialApp(
        title: 'Konverge',
        debugShowCheckedModeBanner: false,
        initialBinding: AppBidding(),
        theme: ThemeData(
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: false,
          fontFamily: AppString.fontFamilyName,
        ),
        initialRoute: Routes.splash,
        getPages: Routes.pages,
      );
    });
  }

  void hideKeyboard(BuildContext context) {
    var currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus!.unfocus();
    }
  }
}
