import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:pinput/pinput.dart';

Future<void> enterOTP() async {
  final AuthController authController = Get.find();

  return showDialog(
    barrierColor: AppColors.white.withOpacity(0.93),
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Obx(() {
        if (authController.hasError.value) {
          Navigator.of(context).pop();
          return const SizedBox();
        }
        return Dialog(
          insetPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: AppColors.dialogBorderGrey,
              width: 0.5,
            ),
            borderRadius: const BorderRadius.all(
              Radius.circular(6.0),
            ),
          ),
          child: SizedBox(
            height: MediaQuery.of(context).size.height / 1.9,
            width: MediaQuery.of(context).size.width - 30,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                child: authController.isLoading.value
                    ? Column(
                        children: [
                          SizedBox(height: 16.h),
                          loadingWidget(),
                          SizedBox(height: 3.h),
                          AppText(
                            text: AppString().pleaseWait,
                            fontSize: 14.dp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.grey,
                          ),
                          const SizedBox(height: 2),
                          AppText(
                            text: AppString().verifyingYou,
                            fontSize: 14.dp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.grey,
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 4.h),
                          Center(
                            child: AppText(
                              textAlign: TextAlign.center,
                              text: AppString().enterVerificationCode,
                              fontSize: 18.dp,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppString.tcccFontFamilyName,
                              color: AppColors.blackTF,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Center(
                            child: AppText(
                              // textAlign: TextAlign.center,
                              text: AppString().codeSentTO,
                              fontSize: 14.dp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          authController.tabIndex.value == 0
                              ? Center(
                                  child: AppText(
                                    text: '${AppString().registered} ${AppString().mobileNumber}',
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.grey,
                                    textAlign: TextAlign.center,
                                  ),
                                )
                              : Center(
                                  child: AppText(
                                    text: '${AppString().registered} ${AppString().emailAddress}',
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.grey,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 70,
                            child: Center(
                              child: AppText(
                                text: authController.tabIndex.value == 0
                                    ? '${authController.dialCode}-${authController.loginIdPhone.text}'
                                    : authController.loginIdEmail.text,
                                fontSize: 13.dp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.blackTF,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Center(
                            child: Pinput(
                              length: 6,
                              onCompleted: (pin) => authController.isOTPFilled.value = true,
                              onChanged: (pin) {
                                if (pin.length == 6) {
                                  authController.isOTPFilled.value = true;
                                } else {
                                  authController.isOTPFilled.value = false;
                                }
                              },
                              controller: authController.otpCon,
                              defaultPinTheme: PinTheme(
                                width: 42,
                                height: 50,
                                textStyle: TextStyle(
                                  fontSize: 20,
                                  color: AppColors.blackTabHeading,
                                  fontWeight: FontWeight.w600,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.textFieldBorderColor,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Center(
                            child: CustomButton(
                              onTap: authController.isOTPFilled.value
                                  ? () async {
                                      authController.hasError.value = false;
                                      if (authController.tabIndex.value == 0) {
                                        await authController.verifyOtpController(
                                          loginId: authController.loginIdPhone.text.trim().startsWith('0')
                                              ? authController.loginIdPhone.text.trim().substring(1)
                                              : authController.loginIdPhone.text.trim(),
                                          emailOrNot: false,
                                          otp: authController.otpCon.text.trim(), fcmToken: authController.fcmToken.value, device: authController.deviceId.value,
                                        );
                                      } else {
                                        await authController.verifyOtpController(
                                          loginId: authController.loginIdEmail.text.trim(),
                                          emailOrNot: true,
                                          otp: authController.otpCon.text.trim(), fcmToken: '', device: '',
                                        );
                                      }
                                    }
                                  : () {},
                              text: AppString().verifyOTP,
                              height: 42.dp,
                              width: 160.dp,
                              color:
                                  authController.isOTPFilled.value ? AppColors.redGradient1 : AppColors.disableButton,
                              textColor: authController.isOTPFilled.value ? AppColors.white : AppColors.disableText,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              const Spacer(),
                              MyRippleEffectWidget(
                                onTap: () {
                                  Get.back();
                                },
                                child: Row(
                                  children: [
                                    AppText(
                                      text: '${AppString().change} ',
                                      fontSize: 14.dp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.redGradient1,
                                    ),
                                    authController.tabIndex.value == 0
                                        ? AppText(
                                            text: AppString().mobileNumber,
                                            fontSize: 14.dp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.redGradient1,
                                          )
                                        : AppText(
                                            text: AppString().emailAddress,
                                            fontSize: 14.dp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.redGradient1,
                                          ),
                                    AppText(
                                      text: ' ?',
                                      fontSize: 14.dp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.redGradient1,
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Obx(
                            () => authController.resendTimer.value == 0
                                ? MyRippleEffectWidget(
                                    onTap: () async {
                                      if (authController.tabIndex.value == 0) {
                                        await authController.getOtpController(
                                            loginId: authController.loginIdPhone.text.trim(),
                                            emailOrNot: false,
                                            whatsappFlag: authController.whatsapp.value,
                                            phoneCode: authController.dialCode.value);
                                        authController.startResendTimer();
                                      } else {
                                        await authController.getOtpController(
                                            loginId: authController.loginIdEmail.text.trim(),
                                            emailOrNot: true,
                                            whatsappFlag: authController.whatsapp.value,
                                            phoneCode: "");
                                        authController.startResendTimer();
                                      }
                                    },
                                    child: Center(
                                      child: AppText(
                                        text: AppString().resendOtp,
                                        fontSize: 14.dp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.redGradient1,
                                      ),
                                    ),
                                  )
                                : Center(
                                    child: AppText(
                                      text: '${AppString().resendOtpIN} ${authController.resendTimer.value} ${AppString().sec}',
                                      fontSize: 14.dp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.redGradient1,
                                    ),
                                  ),
                          ),
                          SizedBox(height: 2.h)
                        ],
                      ),
              ),
            ),
          ),
        );
      });
    },
  );
}
