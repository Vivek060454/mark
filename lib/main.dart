import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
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

import 'helper/notification_helper.dart';


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message)async {
  await Firebase.initializeApp();
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage((message) => _firebaseMessagingBackgroundHandler(message));




  await GetStorage.init();
  await _requestStoragePermission();
  runApp( MarkApp());
}
Future<void> _requestStoragePermission() async {
  final status = await Permission.storage.request();
  final status1 = await Permission.photos.request();

  if (status.isGranted) {
  } else if (status.isDenied) {
  } else if (status.isPermanentlyDenied) {
    openAppSettings();
  }

  if (status1.isGranted) {
  } else if (status1.isDenied) {
  } else if (status1.isPermanentlyDenied) {
    openAppSettings();
  }
}
class MarkApp extends StatelessWidget {
   MarkApp({super.key});
  final NotificationServices notificationServices = NotificationServices();


  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notificationServices.requestNotificationPermission();
      notificationServices.forgroundMessage();
      notificationServices.firebaseInit(context);
      notificationServices.setupInteractMessage(context);
      notificationServices.isTokenRefresh();

      notificationServices.getDeviceToken().then((value){
        if (kDebugMode) {
          log('device token');
          log(value);
        }
      });
    });
    return FlutterSizer(builder: (context, orientation, deviceType) {
      hideKeyboard(context);
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: AppColors.black.withOpacity(0.18),
        systemNavigationBarColor: AppColors.transparent,
      ));
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      return GetMaterialApp(
        title: 'KO MARK',
        debugShowCheckedModeBanner: false,
        initialBinding: AppBidding(),
        theme: ThemeData(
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
