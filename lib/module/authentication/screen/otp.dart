import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/navigation/navigation.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:pinput/pinput.dart';

Future<void> enterOTP() async {
  final AuthController authController = Get.find();

  return showDialog(
    barrierColor: AppColors.white.withOpacity(0.93),
    context: Get.context!,
    builder: (BuildContext context) {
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
          height: MediaQuery.of(context).size.height / 2.3,
          width: MediaQuery.of(context).size.width - 30,
          child: Obx(
            () => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                child: authController.isLoading.value
                    ? const Column(
                        children: [
                          CircularProgressIndicator(),
                        ],
                      )
                    : Column(
                        children: [
                          SizedBox(height: 4.h),
                          AppText(
                            text: AppString.enterVerificationCode,
                            fontSize: 18.dp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppString.tcccFontFamilyName,
                            color: AppColors.blackTF,
                          ),
                          SizedBox(height: 2.h),
                          AppText(
                            text: AppString.codeSentTO,
                            fontSize: 14.dp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey,
                          ),
                          authController.tabIndex.value == 0
                              ? AppText(
                                  text: AppString.mobileNumber,
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                )
                              : AppText(
                                  text: AppString.emailAddress,
                                  fontSize: 14.dp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 70,
                            child: Center(
                              child: AppText(
                                text: authController.loginId.text,
                                fontSize: 13.dp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.blackTF,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Pinput(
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
                          SizedBox(height: 4.h),
                          CustomButton(
                            onTap: authController.isOTPFilled.value
                                ? () {}
                                : () {
                                    Get.toNamed(Routes.progressStepScreen);
                                  },
                            text: AppString.verifyOTP,
                            height: 42.dp,
                            width: 160.dp,
                            color: authController.isOTPFilled.value ? AppColors.redGradient1 : AppColors.disableButton,
                            textColor: authController.isOTPFilled.value ? AppColors.white : AppColors.disableText,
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
                                      text: '${AppString.change} ',
                                      fontSize: 13.dp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.redGradient1,
                                    ),
                                    authController.tabIndex.value == 0
                                        ? AppText(
                                            text: AppString.mobileNumber,
                                            fontSize: 14.dp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.redGradient1,
                                          )
                                        : AppText(
                                            text: AppString.emailAddress,
                                            fontSize: 14.dp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.redGradient1,
                                          ),
                                    AppText(
                                      text: ' ?',
                                      fontSize: 13.dp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.redGradient1,
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                            ],
                          ),
                          SizedBox(height: 2.h),
                        ],
                      ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
