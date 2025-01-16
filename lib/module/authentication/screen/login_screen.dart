import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/helper/toast_helper.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/module/authentication/screen/otp.dart';
import 'package:mark_app/module/authentication/widget/login_textfield.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/custom_textfield.dart';
import 'package:mark_app/widgets/line_animation/line_animation.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final AuthController authController = Get.find();
  late List<Offset> points;
  late AnimationController _controller;
  late Animation<double> _animation;
  double screenHeight = 0;
  double screenWidth = 0;
  late TabController _tabController;

  bool isValidEmail(String value) {
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{1,}$');
    return emailRegex.hasMatch(value);
  }

  bool isValidMobileNumber(String value) {
    final mobileRegex = RegExp(r'^(\+|00)?[1-9][0-9]{6,14}$'); // Allows optional '+' or '00', and 7-15 digits
    return mobileRegex.hasMatch(value);
  }

  String? validateInput(String value) {
    if (isValidEmail(value)) {
      return 'email';
    } else if (isValidMobileNumber(value)) {
      return 'mobile';
    } else {
      return null;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    authController.loginId.text = 'Kalpesh.kamble@kanishkasoftware.com';
    authController.tabIndex.value = 0;
    authController.privacyAgree.value = true;
    authController.termsAgree.value = true;
    // authController.loginId.text = '9757292663';
    _tabController = TabController(length: 2, vsync: this);

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  Image markLogo = Image.asset(
    IconsAsset.mark,
    scale: 6.5,
  );

  void _updatePoints() {
    /// mobile number
    points = [
      Offset(screenWidth * 0, screenHeight * 0.15),
      Offset(screenWidth * 0.20, screenHeight * 0.05),
      Offset(screenWidth * 0.5, screenHeight * 0.06),
      Offset(screenWidth * 0.7, -screenHeight * 0.07),
      Offset(screenWidth, -screenHeight * 0.02),
    ];

    /// email
    // points = [
    //   Offset(screenWidth * -0.05, -screenHeight * 0.06),
    //   Offset(screenWidth * 0.2,screenHeight * 0.1),
    //   Offset(screenWidth * 0.55, screenHeight * 0.05),
    //   Offset(screenWidth * 0.8, screenHeight * 0.16),
    //   Offset(screenWidth * 1 , screenHeight * 0.145),
    // ];
    /// otp
    // points = [
    //   Offset(screenWidth * -0.05, screenHeight * 0.145),
    //   Offset(screenWidth * 0.28, screenHeight * 0.0),
    //   Offset(screenWidth * 0.6, screenHeight * 0.095),
    //   Offset(screenWidth * 0.82, screenHeight * 0.013),
    //   Offset(screenWidth * 1.1 , screenHeight * 0.05),
    // ];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(markLogo.image, context);
    screenHeight = MediaQuery.of(context).size.height;
    screenWidth = MediaQuery.of(context).size.width;
    _updatePoints();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: markLogo,
                ),
                // Expanded(
                //   child: LineAnimation(
                //     points: points,
                //     animation: _animation,
                //     color1: AppColors.redGradient1,
                //     color2: AppColors.orangeGradient2,
                //     color3: AppColors.lightBlueGradient4,
                //   ),
                // ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: AppText(
                    text: AppString.signInToYourAccount,
                    fontSize: 16.dp,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppString.tcccFontFamilyName,
                    color: AppColors.blackHeading,
                  ),
                ),
                SizedBox(height: 2.4.h),
                Obx(
                  () => Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: const Offset(0, -1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 2.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: TabBar(
                              controller: _tabController,
                              indicatorPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                              onTap: (i) {
                                authController.tabIndex.value = i;
                                FocusScope.of(context).unfocus();
                              },
                              indicator: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(6),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.black.withOpacity(0.4),
                                    spreadRadius: 0,
                                    blurRadius: 7,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              labelStyle: TextStyle(
                                fontSize: 14.5.dp,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppString.fontFamilyName,
                                color: AppColors.blackTabHeading,
                              ),
                              unselectedLabelStyle: TextStyle(
                                fontSize: 14.5.dp,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppString.fontFamilyName,
                                color: AppColors.grey,
                              ),
                              tabs: const [
                                Tab(text: 'Mobile Number'),
                                Tab(text: 'Email'),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: authController.tabIndex.value == 0
                              ? AppText(
                                  text: AppString.enterYourMobileNumber,
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                )
                              : AppText(
                                  text: AppString.enterYourEmail,
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                ),
                        ),
                        const SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: authController.tabIndex.value == 0
                              ? LoginTextField(
                                  keyboardType: TextInputType.phone,
                                  controller: authController.loginId,
                                )
                              : LoginTextField(
                                  keyboardType: TextInputType.emailAddress,
                                  controller: authController.loginId,
                                ),
                        ),
                        SizedBox(height: 4.h),
                        Padding(
                          padding: const EdgeInsets.only(left: 12.0),
                          child: Row(
                            children: [
                              MyRippleEffectWidget(
                                onTap: () {
                                  authController.termsAgree.value = !authController.termsAgree.value;
                                },
                                splashColor: AppColors.grey.withOpacity(0.2),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    height: 18,
                                    width: 18,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: AppColors.redTermColor,
                                        width: 1.3,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(2),
                                          color: authController.termsAgree.value
                                              ? AppColors.redTermColor
                                              : AppColors.transparent,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 2),
                              AppText(
                                text: AppString.iAgreeToThe,
                                fontSize: 13.dp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.grey,
                              ),
                              AppText(
                                text: AppString.termsAndConditions,
                                fontSize: 13.dp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackTF,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 12.0),
                          child: Row(
                            children: [
                              MyRippleEffectWidget(
                                onTap: () {
                                  authController.privacyAgree.value = !authController.privacyAgree.value;
                                },
                                splashColor: AppColors.grey.withOpacity(0.2),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    height: 18,
                                    width: 18,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: AppColors.redTermColor,
                                        width: 1.3,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(2),
                                          color: authController.privacyAgree.value
                                              ? AppColors.redTermColor
                                              : AppColors.transparent,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 2),
                              AppText(
                                text: AppString.iHaveReadAndUnderstoodThe,
                                fontSize: 13.dp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.grey,
                              ),
                              AppText(
                                text: AppString.privacyPolicy,
                                fontSize: 13.dp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackTF,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            children: [
                              MyRippleEffectWidget(
                                onTap: () {},
                                borderRadius: 100,
                                child: Image.asset(
                                  IconsAsset.chatIcon,
                                  scale: 5,
                                ),
                              ),
                              Expanded(
                                child: CustomButton(
                                  onTap: () async {
                                    authController.otpCon.clear();
                                    authController.isOTPFilled.value = false;
                                    enterOTP();
                                    // await authController.getOtpController(
                                    //   loginId: authController.loginId.text.trim(),
                                    //   emailOrNot:  authController.tabIndex.value == 0,
                                    // );
                                  },
                                  text: AppString.signIn,
                                  height: 42.dp,
                                ),
                              ),
                              const SizedBox(width: 10),
                            ],
                          ),
                        ),
                        SizedBox(height: 2.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// old code
// Padding(
//   padding: EdgeInsets.symmetric(horizontal: 14.dp),
//   child: Center(
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(height: 160.dp),
//         Center(
//           child: AppText(
//             text: "Login",
//             fontWeight: FontWeight.w600,
//             fontSize: 30.dp,
//             color: AppColors.white,
//             textAlign: TextAlign.center,
//           ),
//         ),
//         SizedBox(height: 80.dp),
//         AppText(
//           text: "Enter email or mobile no. to get otp",
//           fontWeight: FontWeight.w500,
//           fontSize: 17.dp,
//           color: AppColors.white,
//           textAlign: TextAlign.center,
//         ),
//         SizedBox(height: 10.dp),
//         CustomTextField(
//           contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//           hintText: "Enter email or mobile no",
//           controller: authController.loginId,
//         ),
//         SizedBox(height: 60.dp),
//         Obx(
//           () => CustomButton(
//             onTap: authController.isLoading.value
//                 ? () {
//                     AppToast.toastMessage('Please wait...');
//                   }
//                 : () async {
//                     if (authController.loginId.text.trim().isEmpty) {
//                       AppSnackBar.showSnackBar(
//                           message: 'Please enter email or mobile no', title: 'Error');
//                     } else if (validateInput(authController.loginId.text.trim()) == null) {
//                       AppSnackBar.showSnackBar(message: 'Please enter valid input', title: 'Error');
//                     } else {
//                       await authController.getOtpController(
//                         loginId: authController.loginId.text.trim(),
//                         emailOrNot: validateInput(authController.loginId.text.trim()) == 'email',
//                       );
//                     }
//                   },
//             text: authController.isLoading.value ? 'Loading' : 'Continue',
//           ),
//         ),
//         SizedBox(height: 60.dp),
//       ],
//     ),
//   ),
// ),
