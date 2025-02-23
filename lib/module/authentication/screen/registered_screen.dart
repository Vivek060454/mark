
import 'package:country_code_picker/country_code_picker.dart';
import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/module/authentication/controller/resgister_controller.dart';
import 'package:mark_app/module/authentication/screen/registration_otp_dialog.dart';
import 'package:mark_app/module/authentication/widget/login_textfield.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import '../../../model/country_model.dart';
import '../../../utils/navigation/navigation.dart';
import '../../../widgets/drop_dpwn.dart';

class RegisteredScreen extends StatefulWidget {
  const RegisteredScreen({super.key});

  @override
  State<RegisteredScreen> createState() => _RegisteredScreenState();
}

class _RegisteredScreenState extends State<RegisteredScreen> {
  final RegisterControllerController registerControllerController = Get.find();
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';
  late CrispConfig config;


  @override
  void initState() {

    // registerControllerController.isEmailValid.value = 0;
    // registerControllerController.isPhoneValid.value = 0;
    // registerControllerController.ISOCode.value = 'IN';
    registerControllerController.geCountryApi(0);
    config = CrispConfig(
      websiteID: websiteID,
      user: User(
        // email: AppSharedPreference.getEmail,
        // nickName: AppSharedPreference.getUserName,
      ),
    );
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      // appBar: PreferredSize(
      //   preferredSize: Size.fromHeight(60.dp),
      //   child: Padding(
      //     padding: const EdgeInsets.all(8.0),
      //     child: AppBar(
      //       elevation: 0,
      //       backgroundColor: AppColors.white,
      //       leadingWidth: 30.dp,
      //       leading: GestureDetector(
      //         onTap: () => Navigator.pop(context),
      //         child: SvgPicture.asset(
      //           fit: BoxFit.scaleDown,
      //           IconsAsset.back,
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),

            child: Obx(() => registerControllerController.isCountryLoading.value
                ? const CircularLoader()
                : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // IconWidget(
                      //   image: IconsAsset.mark,
                      //   height: MediaQuery.of(context).size.height * 0.1,
                      // ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.04,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: AppText(
                              text: AppString().registration,
                              color: AppColors.shadeGrey1Color,
                              fontWeight: FontWeight.w600,
                              fontSize: 22.dp,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              fontFamily: AppString.tcccFontFamilyName,
                            ),
                          ),
                          MyRippleEffectWidget(
                              onTap: (){
                                Navigator.pop(context);
                              },
                              child: IconWidget(image: IconsAsset.cancel))
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.01,
                      ),
                      AppText(
                        text:
                            AppString().looksLikeYouUsingAuthorizedEmailButHavenRegisteredForMARKYet,
                        color: AppColors.black1TextColor,
                        fontSize: 14.dp,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.5,
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.02,
                      ),
                      RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          text: AppString().registerNo,
                          style: TextStyle(
                            fontSize: 14.dp,
                            fontWeight: FontWeight.w700,
                            fontFamily: "OpenSans",
                            letterSpacing: 0.5,
                            color: AppColors.black1TextColor,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: " ${AppString().inTwoQuickStepsToLog}",
                              style: TextStyle(
                                fontSize: 14.dp,
                                fontWeight: FontWeight.w400,
                                fontFamily: "OpenSans",
                                letterSpacing: 0.5,
                                color: AppColors.black1TextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.04,
                      ),
                      // Divider(),
                      AppText(
                        text: '${AppString().firstName} *',
                        fontSize: 14.dp,
                        overflow: TextOverflow.ellipsis,

                        maxLines: 1,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.01,
                      ),
                      LoginTextField(
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                          hintText: AppString().egJane,
                        onTapOutSide: (PointerDownEvent pony) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        hintFontSize: 14.dp,
                        hintTextColor: AppColors.grey1TextColor,
                        hintTextWeight: FontWeight.w400,
                        suffixIcon:
                            registerControllerController.verifiedFlag.value
                                ? IconWidget(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 13, vertical: 13),
                                    image: IconsAsset.check,
                                    imageColor: AppColors.green,
                                  )
                                : Container(),
                        controller: registerControllerController.firstName,
                        onChanged: (val) {
                          if (val.isEmpty) {
                            return AppString().enterFirstName;
                          } else {
                            return null;
                          }
                        },
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.015,
                      ),
                      AppText(
                        text: '${AppString().lastName} *',
                        fontSize: 14.dp,
                        overflow: TextOverflow.ellipsis,

                        maxLines: 1,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.01,
                      ),
                      LoginTextField(
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        hintText: AppString().egCopper,
                        hintFontSize: 14.dp,
                        hintTextColor: AppColors.grey1TextColor,
                        hintTextWeight: FontWeight.w400,
                        onTapOutSide: (PointerDownEvent pony) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        controller: registerControllerController.lastName,
                        suffixIcon:
                            registerControllerController.verifiedFlag.value
                                ? IconWidget(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 13, vertical: 13),
                                    image: IconsAsset.check,
                                    imageColor: AppColors.green,
                                  )
                                : Container(),
                        onChanged: (val) {
                          if (val.isEmpty) {
                            return AppString().enterLastName;
                          } else {
                            return null;
                          }
                        },
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.015,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.4,
                            child: AppText(
                              text: '${AppString().emailAddress1} *',
                              fontSize: 14.dp,
                              overflow: TextOverflow.ellipsis,

                              maxLines: 1,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey,
                            ),
                          ),
                          registerControllerController.verifiedFlag.value?

                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.4,

                            child: AppText(

                              text: AppString().emailVerified,
                              fontSize: 14.dp,
                              fontWeight: FontWeight.w400,
                              overflow: TextOverflow.ellipsis,

                              maxLines: 1,

                              color: AppColors.green,
                            ),
                          ):Container(),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.01,
                      ),
                      LoginTextField(
                        maxLength: 120,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        onTapOutSide: (PointerDownEvent pony) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        readOnly: registerControllerController.verifiedFlag.value?true:false,

                        hintText: AppString().egYourMail,
                        hintFontSize: 14.dp,
                        hintTextColor: AppColors.grey1TextColor,
                        hintTextWeight: FontWeight.w400,
                        suffixIcon:
                            registerControllerController.verifiedFlag.value
                                ? IconWidget(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 13, vertical: 13),
                                    image: IconsAsset.check,
                                    imageColor: AppColors.green,
                                  )
                                : Container(),

                        controller:
                            registerControllerController.registerIdEmail,
                        onChanged: (val) {
                          registerControllerController
                              .isValidEmail(val.trim());
                        },
                        // maxLength: 120,
                      ),
                      registerControllerController.isEmailValid.value == 1
                          ? AppText(
                        text: AppString().wrongEmail1,
                        fontSize: 10.dp,
                        fontWeight: FontWeight.w600,
                        overflow: TextOverflow.ellipsis,

                        maxLines: 1,

                        color: AppColors.error,
                      )
                          : registerControllerController.isEmailValid.value == 2
                          ? SizedBox()
                          : const SizedBox(),
                      // AppText(
                      //   text: AppString().validEmail,
                      //   fontSize: 10.dp,
                      //   fontWeight: FontWeight.w600,
                      //   color: AppColors.greenDarkColor,
                      // )
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.015,
                      ),

                      registerControllerController.verifiedFlag.value?Container():          Align(
                          alignment: Alignment.topRight,
                          child: MyRippleEffectWidget(
                              onTap:( registerControllerController
                                  .isEmailValid.value ==
                                  1|| registerControllerController
                                  .isEmailValid.value ==
                                  0)
                                  ? null
                                  : () {
                                      registerControllerController.otpCon
                                          .clear();
                                      registerControllerController
                                          .isOTPFilled.value = false;
                                      registerControllerController
                                          .hasError.value = false;
                                      registerControllerController
                                          .getOtpController(
                                              emailId:
                                                  registerControllerController
                                                      .registerIdEmail.text);
                                      enterRegistrationOTP();
                                      registerControllerController
                                          .startResendTimer();
                                    },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
                                decoration: BoxDecoration(
                                  color:registerControllerController
                                      .isEmailValid.value ==
                                      1|| registerControllerController
                                      .isEmailValid.value ==
                                      0
                                      ? AppColors.greyTextColor: AppColors.primaryColor1,
                                  borderRadius: BorderRadius.circular(8)
                                ),
                                child: AppText(
                                  text: AppString().clickHereToVerify,
                                  fontSize: 14.dp,
                                  color:
                                  // registerControllerController
                                  //             .isEmailValid.value ==
                                  //         0
                                  //     ? AppColors.lightGreyText
                                  //     :
                                  AppColors.white,
                                  overflow: TextOverflow.ellipsis,

                                  maxLines: 1,

                                  fontWeight: FontWeight.w400,
                                ),
                              ))),
                      // registerControllerController.verifiedFlag.value
                      //     ? Container()
                      //     : AppText(
                      //         text: registerControllerController
                      //                     .isEmailValid.value ==
                      //                 0
                      //             ? ''
                      //             : 'Verify Email',
                      //         fontSize: 14.dp,
                      //         fontWeight: FontWeight.w400,
                      //         color: AppColors.grey,
                      //       ),
                      // SizedBox(
                      //   height:
                      //       registerControllerController.isEmailValid.value ==
                      //               0
                      //           ? 0
                      //           : MediaQuery.of(context).size.height * 0.01,
                      // ),
                      //
                      // registerControllerController.verifiedFlag.value
                      //     ? Container(
                      //         padding: EdgeInsets.symmetric(
                      //             horizontal: 19, vertical: 11),
                      //         decoration: BoxDecoration(
                      //             color: registerControllerController
                      //                         .isEmailValid.value ==
                      //                     0
                      //                 ? AppColors.shadeGrey1Color
                      //                 : AppColors.primaryColor1,
                      //             borderRadius: BorderRadius.circular(8)),
                      //         child: AppText(
                      //           text: 'Verified',
                      //           color: AppColors.white,
                      //         ),
                      //       )
                      //     : Row(
                      //         mainAxisAlignment:
                      //             MainAxisAlignment.spaceBetween,
                      //         children: [
                      //           registerControllerController
                      //                       .isEmailValid.value ==
                      //                   0
                      //               ? Container()
                      //               : SizedBox(
                      //                   width: MediaQuery.of(context)
                      //                           .size
                      //                           .width *
                      //                       0.6,
                      //                   child: LoginTextField(
                      //                     maxLength: 6,
                      //                     keyboardType: TextInputType.number,
                      //                     textInputAction:
                      //                         TextInputAction.next,
                      //                     onTapOutSide:
                      //                         (PointerDownEvent pony) {
                      //                       FocusManager.instance.primaryFocus
                      //                           ?.unfocus();
                      //                     },
                      //                     controller:
                      //                         registerControllerController
                      //                             .otpCon,
                      //                     onChanged: (val) {
                      //                       if (val.trim().isEmpty) {
                      //                         return 'Enter OTP';
                      //                       } else if (val.length != 6 ||
                      //                           !RegExp(r'^\d{6}$')
                      //                               .hasMatch(val)) {
                      //                         return 'Enter a valid 6-digit OTP';
                      //                       }
                      //                       return null;
                      //                     },
                      //
                      //                     // maxLength: 120,
                      //                   ),
                      //                 ),
                      //           registerControllerController
                      //                   .isOtpLoading.value
                      //               ? const WaveDots()
                      //               : Center(
                      //                   child: MyRippleEffectWidget(
                      //                     onTap:
                      //                         registerControllerController
                      //                                     .isEmailValid
                      //                                     .value ==
                      //                                 0
                      //                             ? null
                      //                             : () {
                      //                                 if (registerControllerController
                      //                                     .getOtPFlag.value) {
                      //                                   registerControllerController
                      //                                       .getVerifyController(
                      //                                           emailId:
                      //                                               registerControllerController
                      //                                                   .registerIdEmail
                      //                                                   .text,
                      //                                           otp: registerControllerController
                      //                                               .otpCon
                      //                                               .text);
                      //                                 } else {
                      //                                   registerControllerController
                      //                                       .getOtpController(
                      //                                           emailId: registerControllerController
                      //                                               .registerIdEmail
                      //                                               .text);
                      //                                   registerControllerController.startResendTimer();
                      //                                 }
                      //                               },
                      //                     child: Align(
                      //                       alignment: Alignment.topRight,
                      //                       child: Container(
                      //                         padding: EdgeInsets.symmetric(
                      //                             horizontal: 19,
                      //                             vertical: 11),
                      //                         decoration: BoxDecoration(
                      //                             color:
                      //                                 registerControllerController
                      //                                             .isEmailValid
                      //                                             .value ==
                      //                                         0
                      //                                     ? AppColors
                      //                                         .shadeGrey1Color
                      //                                     : AppColors
                      //                                         .primaryColor1,
                      //                             borderRadius:
                      //                                 BorderRadius.circular(
                      //                                     8)),
                      //                         child: AppText(
                      //                           text:
                      //                               registerControllerController
                      //                                       .getOtPFlag.value
                      //                                   ? 'Verify Otp'
                      //                                   : 'Get Otp',
                      //                           color: AppColors.white,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                 )
                      //         ],
                      //       ),
                      //
                      // registerControllerController
                      //     .getOtPFlag.value
                      //     ?  Obx(()=> MyRippleEffectWidget(
                      //     onTap: (){
                      //       if(registerControllerController.resendTimer.value==0){
                      //         registerControllerController.startResendTimer();
                      //         registerControllerController
                      //             .getOtpController(
                      //             emailId: registerControllerController
                      //                 .registerIdEmail
                      //                 .text);
                      //       }
                      //       else{
                      //
                      //       }
                      //     },
                      //     child: Align(
                      //         alignment: Alignment.topRight,
                      //         child: AppText(text:registerControllerController.resendTimer.value==0? 'Resend Otp':'Resend otp in ${registerControllerController.resendTimer.value}',fontSize: 13.dp,fontWeight: FontWeight.w600,color: AppColors.primaryColor1,))),):Container(),
                      registerControllerController.verifiedFlag.value?   Container():       SizedBox(
                        height: MediaQuery.of(context).size.height * 0.02,
                      ),
                      // SizedBox(
                      //   height: MediaQuery.of(context).size.height * 0.01,
                      // ),

                      AppText(
                        text: AppString().mobileNumber1,
                        fontSize: 14.dp,
                        overflow: TextOverflow.ellipsis,

                        maxLines: 1,

                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.015,
                      ),
                      LoginTextField(
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.done,
                        onTapOutSide: (PointerDownEvent pony) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        controller:
                            registerControllerController.registerIdPhone,
                        textInputFormatter: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16)
                        ],
                        hintText: AppString().egNumber,
                        hintFontSize: 14.dp,
                        hintTextColor: AppColors.grey1TextColor,
                        hintTextWeight: FontWeight.w400,

                        onChanged: (val) {
                          if (val.length >= 6) {
                            registerControllerController.validatePhoneNumber();
                          } else {
                            registerControllerController.isPhoneValid.value = 0;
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
                                registerControllerController.ISOCode.value = data.code ?? '';
                                registerControllerController.dialCode.value = data.dialCode ?? '';
                              }
                              if (registerControllerController.registerIdPhone.text.trim().length >= 6) {
                                registerControllerController.validatePhoneNumber();
                              }
                            },
                            initialSelection:
                                registerControllerController.ISOCode.value,
                            textStyle: TextStyle(
                              color: AppColors.blackTF,
                              fontSize: 15.3.dp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppString.fontFamilyName,
                            ),
                            comparator: (a, b) {
                              int numA = int.tryParse(
                                      a.dialCode!.replaceAll("+", "")) ??
                                  0;
                              int numB = int.tryParse(
                                      b.dialCode!.replaceAll("+", "")) ??
                                  0;
                              return numA
                                  .compareTo(numB); // Sorting numerically
                            },
                            showCountryOnly: false,
                            showOnlyCountryWhenClosed: false,
                            alignLeft: false,
                            showDropDownButton: true,
                            padding: EdgeInsets.zero,
                            margin:
                                const EdgeInsets.only(right: 10, left: 10),
                            searchDecoration: InputDecoration(
                              enabled: true,
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 12.0, horizontal: 16),
                              fillColor: AppColors.loginTF,
                              border: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(5)),
                                borderSide: BorderSide(
                                    color: AppColors.textFieldBorderColor
                                        .withOpacity(0.6),
                                    width: 1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(5)),
                                borderSide: BorderSide(
                                    color: AppColors.textFieldBorderColor
                                        .withOpacity(0.6),
                                    width: 1),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(5)),
                                borderSide: BorderSide(
                                    color: AppColors.textFieldBorderColor
                                        .withOpacity(0.6),
                                    width: 1),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(5)),
                                borderSide: BorderSide(
                                    color: AppColors.textFieldBorderColor
                                        .withOpacity(0.6),
                                    width: 1),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.02,
                      ),
                      // AppText(
                      //   text: 'Select Ou',
                      //   fontSize: 14.dp,
                      //   fontWeight: FontWeight.w400,
                      //   color: AppColors.grey,
                      // ),
                      // SizedBox(
                      //   height: MediaQuery.of(context).size.height * 0.01,
                      // ),
                      // CustomDropdownWidgetV2<OuDatum>(
                      //   hintText: 'Select Ou',
                      //   dropdownItems: registerControllerController
                      //           .ouModel.value.ouData ??
                      //       [],
                      //   itemLabel: (OuDatum ou) => ou.acronynms ?? '',
                      //   onChanged: (OuDatum? selectedOu) {
                      //     if (selectedOu != null) {
                      //       registerControllerController.selectedOU.value =
                      //           selectedOu.acronynms;
                      //       registerControllerController.ouId.value =
                      //           selectedOu.id ?? 0;
                      //       registerControllerController
                      //           .selectedCountry.value = null;
                      //
                      //       registerControllerController.countryId.value = 0;
                      //       registerControllerController
                      //           .geCountryApi(selectedOu.id ?? 0);
                      //     }
                      //   },
                      // ),
                      // SizedBox(
                      //   height: MediaQuery.of(context).size.height * 0.02,
                      // ),
                      // registerControllerController.selectedOU.value == null
                      //     ? Container()
                      //     : registerControllerController
                      //             .isCountryLoading.value
                      //         ? Container()
                      //         :
                      (registerControllerController
                                      .countryModel.value.ouData ??
                                  [])
                              .isEmpty
                          ? Center(child: AppText(text: '${AppString().noCountry}'))
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text:"${AppString().selectCountry} *",
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                ),
                                SizedBox(
                                  height: MediaQuery.of(context).size.height *
                                      0.01,
                                ),
                                Container(
                                  height: 50,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color:
                                              AppColors.textFieldBorderColor),
                                      borderRadius: BorderRadius.circular(4)),
                                  child: CustomDropdownWidgetV2<CountryDatum>(
                                    contentPadding: EdgeInsets.only(
                                        top: 13, left: 16, right: 16),
                                    fillColor: AppColors.loginTF,
                                    hintText: '${AppString().egIndia}',
                                    dropdownItems:
                                        registerControllerController
                                                .countryModel.value.ouData ??
                                            [],
                                    itemLabel: (CountryDatum country) =>
                                        country.name ?? '',
                                    onChanged: (CountryDatum? selectedOu) {
                                      if (selectedOu != null) {
                                        registerControllerController
                                            .selectedCountry
                                            .value = selectedOu.name;
                                        registerControllerController
                                            .countryId
                                            .value = selectedOu.id??0;
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.02,
                      ),
                      // MyRippleEffectWidget(
                      //   onTap: registerControllerController
                      //           .isORegisterLoading.value
                      //       ? null
                      //       : () {
                      //           if (registerControllerController
                      //                   .firstName.value.text ==
                      //               '') {
                      //             AppSnackBar.showSnackBar(
                      //               title: AppString().errorWord,
                      //               message: 'Enter first Name',
                      //             );
                      //           } else if (registerControllerController
                      //                   .lastName.value.text ==
                      //               '') {
                      //             AppSnackBar.showSnackBar(
                      //               title: AppString().errorWord,
                      //               message: 'Enter last Name',
                      //             );
                      //           } else if (registerControllerController
                      //                   .registerIdEmail.value.text ==
                      //               '') {
                      //             AppSnackBar.showSnackBar(
                      //               title: AppString().errorWord,
                      //               message: 'Enter email',
                      //             );
                      //           } else if (registerControllerController
                      //                   .selectedOU.value ==
                      //               '') {
                      //             AppSnackBar.showSnackBar(
                      //               title: AppString().errorWord,
                      //               message: 'Select Ou',
                      //             );
                      //           } else if (registerControllerController
                      //                   .selectedCountry.value ==
                      //               '') {
                      //             AppSnackBar.showSnackBar(
                      //               title: AppString().errorWord,
                      //               message: 'Select Country',
                      //             );
                      //           } else if (registerControllerController
                      //                   .verifiedFlag.value ==
                      //               false) {
                      //             AppSnackBar.showSnackBar(
                      //               title: AppString().errorWord,
                      //               message: 'Verify Otp',
                      //             );
                      //           } else {
                      //             registerControllerController.registeredController(
                      //                 firstName: registerControllerController
                      //                     .firstName.value.text,
                      //                 lastname: registerControllerController
                      //                     .lastName.value.text,
                      //                 ouId: registerControllerController
                      //                     .ouId.value,
                      //                 countryId: registerControllerController
                      //                     .countryId.value,
                      //                 email: registerControllerController
                      //                     .registerIdEmail.value.text,
                      //                 phoneCode: registerControllerController
                      //                     .dialCode.value,
                      //                 mobile: registerControllerController
                      //                     .registerIdPhone.value.text);
                      //           }
                      //         },
                      //   child: Container(
                      //     padding: EdgeInsets.symmetric(vertical: 8),
                      //     width: MediaQuery.of(context).size.width,
                      //     decoration: BoxDecoration(
                      //         color: AppColors.primaryColor1,
                      //         borderRadius: BorderRadius.circular(8)),
                      //     child: Center(
                      //         child: registerControllerController
                      //                 .isORegisterLoading.value
                      //             ? WaveDots()
                      //             : AppText(
                      //                 text: 'Submit',
                      //                 color: AppColors.white,
                      //                 fontSize: 16.dp,
                      //                 fontWeight: FontWeight.w400,
                      //               )),
                      //   ),
                      // ),

                      Row(
                        children: [
                          MyRippleEffectWidget(
                            onTap: () async {
                              await FlutterCrispChat.openCrispChat(
                                  config: config);
                            },
                            borderRadius: 100,
                            child: Image.asset(
                              IconsAsset.chatIcon,
                              scale: 5,
                            ),
                          ),
                          Expanded(
                            child: CustomButton(
                              onTap: registerControllerController
                                      .isORegisterLoading.value
                                  ? () {}
                                  : () {

                                      if (registerControllerController
                                              .firstName.value.text ==
                                          '') {
                                        AppSnackBar.showSnackBar(
                                          title: AppString().errorWord,
                                          message: AppString().enterFirstName,
                                        );
                                      } else if (registerControllerController
                                              .lastName.value.text ==
                                          '') {
                                        AppSnackBar.showSnackBar(
                                          title: AppString().errorWord,
                                          message:AppString().enterLastName,
                                        );
                                      } else if (registerControllerController
                                              .registerIdEmail.value.text ==
                                          '') {
                                        AppSnackBar.showSnackBar(
                                          title: AppString().errorWord,
                                          message: AppString().enterEmail,
                                        );
                                      }
                                      else if (registerControllerController.registerIdPhone.value.text.isNotEmpty &&
                                          registerControllerController.isPhoneValid.value != 2) {
                                        AppSnackBar.showSnackBar(
                                          title: AppString().errorWord,
                                          message: AppString().invalidPhoneNumber,
                                        );
                                      }
                                      else if (registerControllerController
                                              .countryId.value ==
                                          0) {
                                        AppSnackBar.showSnackBar(
                                          title: AppString().errorWord,
                                          message: AppString().selectCountry,
                                        );
                                      } else if (registerControllerController
                                              .verifiedFlag.value ==
                                          false) {
                                        AppSnackBar.showSnackBar(
                                          title: AppString().errorWord,
                                          message: AppString().verifyEmail,
                                        );
                                      } else {
                                    Get.toNamed(Routes.selectRoleScreen);

                                      }
                                    },
                              text: AppString().next,
                              height: 42.dp,
                              color:  registerControllerController
                                  .isORegisterLoading.value

                              ? AppColors.disableText
                                  : AppColors.primaryColor1,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                      ),

                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.02,
                      ),
                    ],
                  ),
                )),
          )),
    );
  }
}
