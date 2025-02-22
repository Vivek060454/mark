import 'dart:io';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/module/authentication/screen/otp_dialog.dart';
import 'package:mark_app/module/authentication/screen/terms_screen.dart';
import 'package:mark_app/module/authentication/widget/login_textfield.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import 'package:upgrader/upgrader.dart';

import '../../../utils/navigation/navigation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final AuthController authController = Get.find();
  final ProfileController profileController = Get.find();

  late List<Offset> points;
  late AnimationController _controller;
  late Animation<double> _animation;
  double screenHeight = 0;
  double screenWidth = 0;
  late TabController _tabController;
  final GlobalKey appBarKey = GlobalKey();
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';
  late CrispConfig config;

  Future<void> _validatePhoneNumber() async {
    try {
      String phoneText = authController.loginIdPhone.text;

      String trimmedPhone = phoneText.startsWith('0') ? phoneText.substring(1) : phoneText;
      final parsedPhone = PhoneNumber.parse(trimmedPhone,
          callerCountry: IsoCode.values.firstWhere(
            (iso) => iso.name == authController.ISOCode.value,
            orElse: () => IsoCode.IN,
          ));
      authController.isPhoneValid.value = parsedPhone.isValid() == true ? 2 : 1;
    } catch (e) {
      authController.isPhoneValid.value = 1;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();


    WidgetsBinding.instance.addPostFrameCallback((_) {

      authController.tabIndex.value = 1;
      authController.isEmailValid.value = 0;
      authController.isPhoneValid.value = 0;
      authController.loginIdEmail.clear();
      authController.privacyAgree.value = false;
      authController.termsAgree.value = false;
      authController.ISOCode.value = 'IN';
      authController.getFCMToken();
      authController.fetchDeviceInfo();
      apiCall();});
    if (kDebugMode) {
      // authController.loginIdEmail.text = 'Kalpesh.kamble@kanishkasoftware.com';
      // authController.loginIdEmail.text = 'Vivekprajapati@gmail.com';
      // authController.loginIdEmail.text = 'yogeshsavarkar@gmail.com';
      // authController.loginIdEmail.text = 'aniketpatil77@mailinator.com';
      // authController.loginIdPhone.text = '9757292663';
      // authController.loginIdPhone.text = '7878784562';
      // authController.isEmailValid.value = 2;
      // authController.isPhoneValid.value = 2;
    }
    _tabController = TabController(length: 2, vsync: this,initialIndex: 1);
    config = CrispConfig(
      websiteID: websiteID,
      user: User(
          // email: AppSharedPreference.getEmail,
          // nickName: AppSharedPreference.getUserName,
          ),
    );
    // _controller = AnimationController(
    //   duration: const Duration(seconds: 3),
    //   vsync: this,
    // );
    // _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    // _controller.forward();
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

  apiCall() async {
    await profileController.privacyApi();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: true,
      body:
      UpgradeAlert(
      upgrader: Upgrader(durationUntilAlertAgain: const Duration(seconds: 2)),
    dialogStyle: Platform.isIOS ? UpgradeDialogStyle.cupertino : UpgradeDialogStyle.material,
    barrierDismissible: false,
    showIgnore: false,
    showLater: false,
        child: SafeArea(
          child: Stack(
            children: [
              MediaQuery.of(context).viewInsets.bottom > 0
                  ? SizedBox()
                  : Positioned(
                      child: SvgPicture.asset(
                      LineAsset.login,
                      width: MediaQuery.of(context).size.width,
                    )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // SizedBox(height: 4.h),
                  Padding(
                    padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.09, left: MediaQuery.of(context).size.width * 0.03),
                    child: IconWidget(
                      image: IconsAsset.mark,
                      width: MediaQuery.of(context).size.width * 0.45,
                    ),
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
                      text: AppString().signInToYourAccount,
                      fontSize: 16.dp,
                      fontWeight: FontWeight.w600,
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
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppString.fontFamilyName,
                                  color: AppColors.blackTabHeading,
                                ),
                                unselectedLabelStyle: TextStyle(
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppString.fontFamilyName,
                                  color: AppColors.grey,
                                ),
                                tabs: [
                                  Tab(text: AppString().mobileNumberAllCaps),
                                  Tab(text: AppString().email),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: authController.tabIndex.value == 0
                                ? AppText(
                                    text: AppString().enterYourMobileNumber,
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w400,
                                    color: authController.isPhoneValid.value == 1 ? AppColors.redColor : AppColors.grey,
                                  )
                                : AppText(
                                    text: AppString().enterYourEmail,
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w400,
                                    color: authController.isEmailValid.value == 1 ? AppColors.redColor : AppColors.grey,
                                  ),
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: authController.tabIndex.value == 0
                                ? LoginTextField(
                                    keyboardType: TextInputType.phone,
                                    textInputAction: TextInputAction.done,
                                    onTapOutSide: (PointerDownEvent pony) {
                                      FocusManager.instance.primaryFocus?.unfocus();
                                    },
                                    controller: authController.loginIdPhone,
                                    textInputFormatter: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(16)
                                    ],
                                    onChanged: (val) {
                                      if (val.length >= 6) {
                                        _validatePhoneNumber();
                                      } else {
                                        authController.isPhoneValid.value = 0;
                                      }
                                    },
                                    prefixIcon: Theme(
                                      data: Theme.of(context).copyWith(
                                        splashColor: AppColors.transparent,
                                        highlightColor: AppColors.transparent,
                                      ),
                                      child: CountryCodePicker(
                                        flagWidth: 20,
                                        onChanged: (data) {
                                          if (data.toString() != 'null') {
                                            authController.ISOCode.value = data.code ?? '';
                                            authController.dialCode.value = data.dialCode ?? '';
                                          }
                                          if (authController.loginIdPhone.text.trim().length >= 6) {
                                            _validatePhoneNumber();
                                          }
                                        },
                                        initialSelection: authController.ISOCode.value,
                                        textStyle: TextStyle(
                                          color: AppColors.blackTF,
                                          fontSize: 15.3.dp,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: AppString.fontFamilyName,
                                        ),
                                        comparator: (a, b) {
                                          int numA = int.tryParse(a.dialCode!.replaceAll("+", "")) ?? 0;
                                          int numB = int.tryParse(b.dialCode!.replaceAll("+", "")) ?? 0;
                                          return numA.compareTo(numB); // Sorting numerically
                                        },
                                        showCountryOnly: false,
                                        showOnlyCountryWhenClosed: false,
                                        alignLeft: false,
                                        showDropDownButton: true,
                                        padding: EdgeInsets.zero,
                                        margin: const EdgeInsets.only(right: 10, left: 10),
                                        searchDecoration: InputDecoration(
                                          enabled: true,
                                          contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16),
                                          fillColor: AppColors.loginTF,
                                          border: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(Radius.circular(5)),
                                            borderSide: BorderSide(
                                                color: AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(Radius.circular(5)),
                                            borderSide: BorderSide(
                                                color: AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(Radius.circular(5)),
                                            borderSide: BorderSide(
                                                color: AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(Radius.circular(5)),
                                            borderSide: BorderSide(
                                                color: AppColors.textFieldBorderColor.withOpacity(0.6), width: 1),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : LoginTextField(
                                    maxLength: 120,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.done,
                                    onTapOutSide: (PointerDownEvent pony) {
                                      FocusManager.instance.primaryFocus?.unfocus();
                                    },
                                    controller: authController.loginIdEmail,
                                    onChanged: (val) {
                                      authController.isValidEmail(val.trim());
                                    },
                                    // maxLength: 120,
                                  ),
                          ),
                          if (authController.tabIndex.value == 0)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: authController.isPhoneValid.value == 1
                                  ? AppText(
                                      text: AppString().wrongMobileNumber,
                                      fontSize: 10.dp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.error,
                                    )
                                  : authController.isPhoneValid.value == 2
                                      ? AppText(
                                          text: AppString().validMobileNumber,
                                          fontSize: 10.dp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.greenDarkColor,
                                        )
                                      : const SizedBox(),
                            ),
                          if (authController.tabIndex.value == 1)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: authController.isEmailValid.value == 1
                                  ? AppText(
                                      text: AppString().wrongEmail,
                                      fontSize: 10.dp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.error,
                                    )
                                  : authController.isEmailValid.value == 2
                                      ? AppText(
                                          text: AppString().validEmail,
                                          fontSize: 10.dp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.greenDarkColor,
                                        )
                                      : const SizedBox(),
                            ),
                          SizedBox(height: 4.h),

                          // Align(
                          //   alignment: Alignment.topRight,
                          //   child: MyRippleEffectWidget(
                          //       onTap: (){
                          //         Get.toNamed(
                          //          Routes.registeredScreen
                          //         );
                          //       },
                          //       child: Padding(
                          //         padding: const EdgeInsets.symmetric(horizontal: 19),
                          //         child: AppText(text: 'Registered ?',color: AppColors.primaryColor1,fontSize: 14.dp,fontWeight: FontWeight.w400,),
                          //       )),
                          // ),
                          // SizedBox(height: 1.h),

                        if  (authController.tabIndex.value == 0)
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: MyRippleEffectWidget(
                              onTap: (){
                                  authController.whatsapp.value =
                                      !authController.whatsapp.value;
                              },
                              child: Row(
                                children: [
                                  // MyRippleEffectWidget(
                                  // onTap: () {
                                  //   authController.termsAgree.value =
                                  //       !authController.termsAgree.value;
                                  // },

                                // splashColor: AppColors.grey.withOpacity(0.2),
                                // child:
                                Padding(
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
                                          color: authController.whatsapp.value
                                              ? AppColors.redTermColor
                                              : AppColors.transparent,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // ),
                                const SizedBox(width: 2),
                                AppText(
                                  text: AppString().receiveOTPVia ,
                                  fontSize: 13.dp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                ),
                               IconWidget(image: IconsAsset.whatsappLogo),
                                AppText(
                                  text: " ${AppString().whatsApp}",
                                  fontSize: 13.dp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackTF,
                                  // ),
                                ),
                              ],
                            ),
                          ),
                        ),

                          Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: MyRippleEffectWidget(
                              onTap: authController.termsAgree.value
                                  ? () {
                                      authController.termsAgree.value = false;
                                    }
                                  : () async {
                                      // if (!await CheckInternetConnection()
                                      //     .internetAvailable()) {
                                      //   AppSnackBar.noInterNetSnackBar();
                                      //   return;
                                      // }
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: AppColors.transparent,
                                        builder: (context) => ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(30),
                                            topRight: Radius.circular(30),
                                          ),
                                          child: Container(
                                            height: MediaQuery.of(context).size.height * 0.7,
                                            decoration: BoxDecoration(
                                              color: AppColors.lightShadeGreyColor,
                                              borderRadius: const BorderRadius.only(
                                                topLeft: Radius.circular(15),
                                                topRight: Radius.circular(15),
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
                                            child: const TermsScreen(
                                              data: 'terms',
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                              splashColor: AppColors.grey.withOpacity(0.2),
                              child: Row(
                                children: [
                                  // MyRippleEffectWidget(
                                  // onTap: () {
                                  //   authController.termsAgree.value =
                                  //       !authController.termsAgree.value;
                                  // },

                                  // splashColor: AppColors.grey.withOpacity(0.2),
                                  // child:
                                  Padding(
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
                                  // ),
                                  const SizedBox(width: 2),
                                  Expanded(
                                    child: Wrap(
                                      children: [
                                        AppText(
                                          text: '${AppString().iAgreeToThe} ',
                                          fontSize: 13.dp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.grey,
                                        ),
                                        // InkWell(
                                        // onTap: () {
                                        //   showModalBottomSheet(
                                        //     context: context,
                                        //     isScrollControlled: true,
                                        //     backgroundColor: AppColors.transparent,
                                        //     builder: (context) => ClipRRect(
                                        //       borderRadius: const BorderRadius.only(
                                        //         topLeft: Radius.circular(30),
                                        //         topRight: Radius.circular(30),
                                        //       ),
                                        //       child: Container(
                                        //         height:
                                        //             MediaQuery.of(context).size.height *
                                        //                 0.7,
                                        //         decoration: BoxDecoration(
                                        //           color: AppColors.lightShadeGreyColor,
                                        //           borderRadius: const BorderRadius.only(
                                        //             topLeft: Radius.circular(15),
                                        //             topRight: Radius.circular(15),
                                        //           ),
                                        //           boxShadow: [
                                        //             BoxShadow(
                                        //               color: AppColors.black
                                        //                   .withOpacity(0.2),
                                        //               spreadRadius: 1,
                                        //               blurRadius: 8,
                                        //               offset: const Offset(0, -1),
                                        //             ),
                                        //           ],
                                        //         ),
                                        //         child: const TermsScreen(
                                        //           data: 'terms',
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   );
                                        // },
                                        // child:
                                        AppText(
                                          text: AppString().endUserLicenseAgreement,
                                          fontSize: 13.dp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.blackTF,
                                          // ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: MyRippleEffectWidget(
                              onTap: authController.privacyAgree.value
                                  ? () {
                                      authController.privacyAgree.value = false;
                                    }
                                  : () async {
                                      // if (!await CheckInternetConnection()
                                      //     .internetAvailable()) {
                                      //   AppSnackBar.noInterNetSnackBar();
                                      //   return;
                                      // }
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: AppColors.transparent,
                                        builder: (context) => ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(30),
                                            topRight: Radius.circular(30),
                                          ),
                                          child: Container(
                                            height: MediaQuery.of(context).size.height * 0.7,
                                            decoration: BoxDecoration(
                                              color: AppColors.lightShadeGreyColor,
                                              borderRadius: const BorderRadius.only(
                                                topLeft: Radius.circular(15),
                                                topRight: Radius.circular(15),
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
                                            child: const TermsScreen(
                                              data: 'privacy',
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // MyRippleEffectWidget(
                                  // onTap: () {
                                  //   authController.privacyAgree.value =
                                  //       !authController.privacyAgree.value;
                                  // },
                                  // splashColor: AppColors.grey.withOpacity(0.2),
                                  // child:
                                  Padding(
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
                                    // ),
                                  ),
                                  const SizedBox(width: 2),
                                  Expanded(
                                    child: Wrap(
                                      children: [
                                        AppText(
                                          text: '${AppString().iHaveReadAndUnderstoodThe} ',
                                          fontSize: 13.dp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.grey,
                                        ),
                                        // InkWell(
                                        // onTap: () {
                                        //   showModalBottomSheet(
                                        //     context: context,
                                        //     isScrollControlled: true,
                                        //     backgroundColor: AppColors.transparent,
                                        //     builder: (context) => ClipRRect(
                                        //       borderRadius: const BorderRadius.only(
                                        //         topLeft: Radius.circular(30),
                                        //         topRight: Radius.circular(30),
                                        //       ),
                                        //       child: Container(
                                        //         height:
                                        //             MediaQuery.of(context).size.height *
                                        //                 0.7,
                                        //         decoration: BoxDecoration(
                                        //           color: AppColors.lightShadeGreyColor,
                                        //           borderRadius: const BorderRadius.only(
                                        //             topLeft: Radius.circular(15),
                                        //             topRight: Radius.circular(15),
                                        //           ),
                                        //           boxShadow: [
                                        //             BoxShadow(
                                        //               color: AppColors.black
                                        //                   .withOpacity(0.2),
                                        //               spreadRadius: 1,
                                        //               blurRadius: 8,
                                        //               offset: const Offset(0, -1),
                                        //             ),
                                        //           ],
                                        //         ),
                                        //         child: const TermsScreen(
                                        //           data: 'privacy',
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   );
                                        // },
                                        // child:
                                        AppText(
                                          text: AppString().privacyPolicy,
                                          fontSize: 13.dp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.blackTF,
                                          overflow: TextOverflow.ellipsis,
                                          // ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              children: [
                                MyRippleEffectWidget(
                                  onTap: () async {
                                    await FlutterCrispChat.openCrispChat(config: config);
                                  },
                                  borderRadius: 100,
                                  child: Image.asset(
                                    IconsAsset.chatIcon,
                                    scale: 5,
                                  ),
                                ),
                                Expanded(
                                  child: CustomButton(
                                    onTap: (authController.tabIndex.value == 1 &&
                                                authController.isEmailValid.value != 2) ||
                                            (authController.tabIndex.value == 0 && authController.isPhoneValid.value != 2)
                                        ? () {}
                                        : () async {
                                            if (authController.termsAgree.value == false) {
                                              AppSnackBar.showSnackBar(
                                                title: '',
                                                // title:AppString().errorWord,
                                                message: AppString().pleaseAcceptEndUserLicenseAgreement,
                                              );
                                            } else if (authController.privacyAgree.value == false) {
                                              AppSnackBar.showSnackBar(
                                                title: '',
                                                // title: AppString().errorWord,
                                                message: AppString().pleaseAcceptPrivacyPolicy,
                                              );
                                            } else {
                                              authController.otpCon.clear();
                                              authController.isOTPFilled.value = false;
                                              authController.hasError.value = false;
                                              enterOTP();
                                              authController.startResendTimer();
                                              if (authController.tabIndex.value == 0) {
                                                await authController.getOtpController(

                                                    loginId: authController.loginIdPhone.text.trim().startsWith('0')
                                                        ? authController.loginIdPhone.text.trim().substring(1)
                                                        : authController.loginIdPhone.text.trim(),
                                                    emailOrNot: false,
                                                    phoneCode: authController.dialCode.value, whatsappFlag: authController.whatsapp.value);
                                              } else {
                                                await authController.getOtpController(
                                                    loginId: authController.loginIdEmail.text.trim(),
                                                    emailOrNot: true,
                                                    phoneCode: "",
                                                    whatsappFlag: authController.whatsapp.value);
                                              }
                                            }
                                          },
                                    text: AppString().signIn,
                                    height: 42.dp,
                                    color: (authController.tabIndex.value == 1 &&
                                                authController.isEmailValid.value != 2) ||
                                            (authController.tabIndex.value == 0 && authController.isPhoneValid.value != 2)
                                        ? AppColors.disableButton
                                        : AppColors.redGradient1,
                                    textColor: (authController.tabIndex.value == 1 &&
                                                authController.isEmailValid.value != 2) ||
                                            (authController.tabIndex.value == 0 && authController.isPhoneValid.value != 2)
                                        ? AppColors.disableText
                                        : AppColors.white,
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
      ),
    );
  }
}
