import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/helper/toast_helper.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController authController = Get.find();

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
    // authController.loginId.text = '9757292663';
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
                          text: "Login",
                          fontWeight: FontWeight.w600,
                          fontSize: 30.dp,
                          color: AppColors.white,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: 80.dp),
                      AppText(
                        text: "Enter email or mobile no. to get otp",
                        fontWeight: FontWeight.w500,
                        fontSize: 17.dp,
                        color: AppColors.white,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10.dp),
                      CustomTextField(
                        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                        hintText: "Enter email or mobile no",
                        controller: authController.loginId,
                      ),
                      SizedBox(height: 60.dp),
                      Obx(
                        () => CustomButton(
                          onTap: authController.isLoading.value
                              ? () {
                                  AppToast.toastMessage('Please wait...');
                                }
                              : () async {
                                  if (authController.loginId.text.trim().isEmpty) {
                                    AppSnackBar.showSnackBar(
                                        message: 'Please enter email or mobile no', title: 'Error');
                                  } else if (validateInput(authController.loginId.text.trim()) == null) {
                                    AppSnackBar.showSnackBar(message: 'Please enter valid input', title: 'Error');
                                  } else {
                                    await authController.getOtpController(
                                      loginId: authController.loginId.text.trim(),
                                      emailOrNot: validateInput(authController.loginId.text.trim()) == 'email',
                                    );
                                  }
                                },
                          text: authController.isLoading.value ? 'Loading' : 'Continue',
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
