import 'package:get/get.dart';
import 'package:mark_app/module/authentication/screen/login_screen.dart';
import 'package:mark_app/module/authentication/screen/select_role_screen.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/module/home/home_screen.dart';
import 'package:mark_app/module/mit/screen/congratulations_screen.dart';
import 'package:mark_app/module/mit/screen/create_order_screen.dart';
import 'package:mark_app/module/mit/screen/qr_scanner_screen.dart';
import 'package:mark_app/module/profile/screen/edit_profile_screen.dart';
import 'package:mark_app/module/profile/screen/profile_screen.dart';
import 'package:mark_app/module/select_language_and_avatar/screen/language_screen_from_profile.dart';
import 'package:mark_app/module/select_language_and_avatar/screen/progress_step_screen.dart';
import 'package:mark_app/module/select_language_and_avatar/screen/select_avatar_screen.dart';
import 'package:mark_app/module/select_language_and_avatar/screen/select_language_screen.dart';
import 'package:mark_app/module/splash/screen/splash_screen.dart';
import 'package:mark_app/module/splash/screen/welcome_splash_screen.dart';

import '../../module/Notification/notification_screen.dart';
import '../../module/authentication/screen/registered_screen.dart';
import '../../module/authentication/screen/registration_splash.dart';
import '../../module/camera_module/screen/face_detect_camera_screen.dart';
import '../../module/chatroom/screen/chat_room.dart';
import '../../module/chatroom/screen/single_chat_room.dart';
import '../../module/home/post_screen.dart';
import '../../module/home/widget/crate_post_widget.dart';
import '../../module/mit/screen/mit_task_form_screen_v2.dart';
import '../../module/profile/screen/ou_screen.dart';
import '../../module/profile/service/privacy_policy.dart';

mixin Routes {
  static const defaultTransition = Transition.rightToLeft;

  static const String splash = '/splash';
  static const String login = '/login';
  static const String bottomNavigationScreen = '/bottomNavigationScreen';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String swipeRightCameraScreen = '/swipeRightCameraScreen';
  static const String selectAvatarScreen = '/selectAvatarScreen';
  static const String selectLanguageScreen = '/selectLanguageScreen';
  static const String progressStepScreen = '/progressStepScreen';
  static const String welcomeSplashScreen = '/welcomeSplashScreen';
  static const String editProfileScreen = '/editProfileScreen';
  static const String qrScannerScreen = '/qrScannerScreen';
  static const String createOrderScreen = '/createOrderScreen';
  static const String congratulationsScreen = '/congratulationsScreen';
  static const String mitTaskFormScreen = '/mitTaskFormScreen';
  static const String createPostBottomSheet = '/createPostBottomSheet';
  static const String postGalleryScreen = '/postGalleryScreen';
  static const String privacyPolicyScreen = '/privacyPolicyScreen';
  static const String faceDetectCameraScreen = '/faceDetectCameraScreen';
  static const String chatRoomScreen = '/chatRoomScreen';
  static const String singleChatRoomScreen = '/singleChatRoomScreen';
  static const String notificationScreen = '/notificationScreen';
  static const String termsLoginScreen = '/termsLoginScreen';

  static const String languageScreen = '/languageScreen';
  static const String ouScreenFromProfile = '/ouScreenFromProfile';
  static const String registeredScreen = '/registeredScreen';
  static const String selectRoleScreen = '/selectRoleScreen';
  static const String registrationSplash = '/registrationSplash';



  static List<GetPage<dynamic>> pages = [
    GetPage<dynamic>(
      name: splash,
      page: () => const SplashScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: welcomeSplashScreen,
      page: () => const WelcomeSplashScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: login,
      page: () => const LoginScreen(),
      transition: Transition.noTransition,
    ),
    GetPage<dynamic>(
      name: bottomNavigationScreen,
      page: () => const BottomNavigationScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: home,
      page: () => const HomeScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: profile,
      page: () => const ProfileScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: selectAvatarScreen,
      page: () => const SelectAvatarScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: selectLanguageScreen,
      page: () => const SelectLanguageScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: progressStepScreen,
      page: () => const ProgressStepScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: editProfileScreen,
      page: () => const EditProfileScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: createOrderScreen,
      page: () => const CreateOrderScreen(
        isEdit: false,
      ),
      transition: Transition.downToUp,
    ),
    GetPage<dynamic>(
      name: congratulationsScreen,
      page: () => const CongratulationsScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: qrScannerScreen,
      page: () => const QRScannerScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: mitTaskFormScreen,
      page: () => const TaskFormScreenV2(
        isEdit: false,
      ),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: createPostBottomSheet,
      page: () => const CreatePostBottomSheet(),
      // page: () =>  const CreatePostBottomSheet(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: postGalleryScreen,
      page: () => const PostGalleryScreen(),
      // page: () =>  const PostGalleryScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: privacyPolicyScreen,
      page: () => const PrivacyPolicy(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: faceDetectCameraScreen,
      page: () => const FaceDetectCameraScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: chatRoomScreen,
      page: () => const ChatRoomScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: singleChatRoomScreen,
      page: () => const SingleChatRoomScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: notificationScreen,
      page: () => const NotificationScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: languageScreen,
      page: () => const LanguageScreenFromProfile(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: ouScreenFromProfile,
      page: () => const OuScreenFromProfile(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: registeredScreen,
      page: () => const RegisteredScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: selectRoleScreen,
      page: () => const SelectRoleScreen(),
      transition: defaultTransition,
    ),
    GetPage<dynamic>(
      name: registrationSplash,
      page: () => const RegistrationSplash(),
      transition: defaultTransition,
    ),


  ];
}
