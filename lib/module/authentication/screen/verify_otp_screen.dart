import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/argument_helper_model.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/helper/toast_helper.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/custom_textfield.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final AuthController authController = Get.find();
  ArgumentModel? model;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    model = Get.arguments;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.dp),
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 160.dp),
                      Center(
                        child: AppText(
                          text: "Verify OTP",
                          fontWeight: FontWeight.w600,
                          fontSize: 30.dp,
                          color: AppColors.white,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: 80.dp),
                      AppText(
                        text: "Enter otp",
                        fontWeight: FontWeight.w500,
                        fontSize: 17.dp,
                        color: AppColors.white,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10.dp),
                      OtpTextField(
                        numberOfFields: 6,
                        borderColor: AppColors.primaryColor,
                        cursorColor: AppColors.white,
                        textStyle: TextStyle(
                          color: AppColors.white,
                        ),
                        showFieldAsBox: false,
                        onCodeChanged: (String code) {
                          authController.otpCon.text = code;
                        },
                        onSubmit: (String verificationCode) {
                          authController.otpCon.text = verificationCode;
                        },
                      ),
                      SizedBox(height: 60.dp),
                      Obx(
                        () => CustomButton(
                          onTap: authController.isLoading.value
                              ? () {
                                  AppToast.toastMessage('Please wait...');
                                }
                              : () async {
                                  if (authController.otpCon.text.trim().isEmpty) {
                                    AppSnackBar.showSnackBar(message: 'Please enter OTP', title: 'Error');
                                  } else if (authController.otpCon.text.trim().length != 6) {
                                    AppSnackBar.showSnackBar(message: 'Please enter valid OTP', title: 'Error');
                                  } else {
                                    await authController.verifyOtpController(
                                      loginId: model?.loginId ?? '',
                                      emailOrNot: model?.emailOrNot ?? false,
                                      otp: authController.otpCon.text.trim(),
                                    );
                                  }
                                },
                          text: authController.isLoading.value ? 'Loading' : 'Verify OTP',
                        ),
                      ),
                      SizedBox(height: 60.dp),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
