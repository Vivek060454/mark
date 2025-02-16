import 'dart:developer';
import 'dart:io';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mark_app/local_db/local_db_helper.dart';
import 'package:mark_app/utils/app_binding.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'helper/notification_helper.dart';


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message)async {
  await Firebase.initializeApp();
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await GetStorage.init();
  await _requestStoragePermission();
  _initializePlatformState();
  // await Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
  FirebaseMessaging.onBackgroundMessage((message) => _firebaseMessagingBackgroundHandler(message));
  await SentryFlutter.init(
        (options) {
      options.dsn = 'https://ffcbf0b16f65741530452d6e1f3e303f@o4508818387435520.ingest.us.sentry.io/4508818411487232';
      options.reportSilentFlutterErrors = true;
      options.tracesSampleRate = 1.0;
        },
    appRunner: () => runApp(
      SentryWidget(
        child: MarkApp(),
      ),
    ),
  );




  // runApp( MarkApp());
}

Future<bool> _initializePlatformState() async {
  bool isJailBroken = false;
  bool isDeveloperMode = false;
  bool isRealDevice = false;
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  try {
    isJailBroken = await FlutterJailbreakDetection.jailbroken;
    isDeveloperMode = await FlutterJailbreakDetection.developerMode;
  } on PlatformException {}

  if (Platform.isAndroid) {
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    isRealDevice = androidInfo.isPhysicalDevice;
  } else if (Platform.isIOS) {
    IosDeviceInfo iosDeviceInfo = await deviceInfo.iosInfo;
    isRealDevice = iosDeviceInfo.isPhysicalDevice;
  }
  if(kDebugMode && !isRealDevice){
    return isJailBroken || isRealDevice;
  }else{
    return isJailBroken || !isRealDevice;
  }
}
Future<void> _requestStoragePermission() async {
  // Request storage, photos, and camera permissions
  final statusStorage = await Permission.storage.request();
  final statusPhotos = await Permission.photos.request();
  final statusCamera = await Permission.camera.request();
  // final mediaIOSPhotos = await Permission.mediaLibrary.request();
  final PermissionStatus storagePermission = await Permission.storage.status;
  final PermissionStatus cameraPermission = await Permission.camera.status;
  final PermissionStatus photoPermission = await Permission.photos.status;

  // Check the status for each permission and handle accordingly
  // if (statusStorage.isGranted) {
  //   print("Storage permission granted");
  // } else if (statusStorage.isDenied) {
  //   print("Storage permission denied");
  // } else if (statusStorage.isPermanentlyDenied) {
  //   print("Storage permission permanently denied");
  //   openAppSettings();
  // }
  //
  // if (statusPhotos.isGranted) {
  //   print("Photos permission granted");
  // } else if (statusPhotos.isDenied) {
  //   print("Photos permission denied");
  // } else if (statusPhotos.isPermanentlyDenied) {
  //   print("Photos permission permanently denied");
  //   openAppSettings();
  // }
  //
  // if (statusCamera.isGranted) {
  //   print("Camera permission granted");
  // } else if (statusCamera.isDenied) {
  //   print("Camera permission denied");
  // } else if (statusCamera.isPermanentlyDenied) {
  //   print("Camera permission permanently denied");
  //   openAppSettings();
  // }

  // Request permission for photo manager (for accessing media storage)
  // final PermissionState permission = await PhotoManager.requestPermissionExtend();
  //
  // if (permission == PermissionState.authorized) {
  //   print("PhotoManager permission granted");
  // } else {
  //   print("PhotoManager permission denied");
  // }
}

// Future<void> _requestStoragePermission() async {
//   final status = await Permission.storage.request();
//   final status1 = await Permission.photos.request();
//   final PermissionStatus storagePermission = await Permission.storage.status;
//   final PermissionStatus cameraPermission = await Permission.camera.status;
//   final PermissionStatus photoPermission = await Permission.photos.status;
//   final PermissionState permission =
//   await PhotoManager.requestPermissionExtend();
//   if (status.isGranted) {
//   } else if (status.isDenied) {
//   } else if (status.isPermanentlyDenied) {
//     openAppSettings();
//   }
//
//   if (status1.isGranted) {
//   } else if (status1.isDenied) {
//   } else if (status1.isPermanentlyDenied) {
//     openAppSettings();
//   }
// }
class MarkApp extends StatefulWidget  {
   MarkApp({super.key});

  @override
  State<MarkApp> createState() => _MarkAppState();
}

class _MarkAppState extends State<MarkApp>  with WidgetsBindingObserver{
  final NotificationServices notificationServices = NotificationServices();
  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer =
  FirebaseAnalyticsObserver(analytics: analytics);


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      print("App Resumed - Stay on the same screen");
    }
  }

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
