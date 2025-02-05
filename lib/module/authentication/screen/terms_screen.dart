import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/authentication/controller/auth_controller.dart';
import 'package:mark_app/module/profile/controller/profile_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/loading_widget.dart';

class TermsScreen extends StatefulWidget {
  final String data;

  const TermsScreen({super.key, required this.data});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  final ProfileController profileController = Get.find();
  final AuthController authController = Get.find();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(
        () => profileController.privacyLoading.value
            ? SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: loadingWidget(),
              )
            : SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Column(
                    children: <Widget>[
                      // Header Row
                      Row(
                        children: [
                          const SizedBox(width: 14),
                          CircleAvatar(
                            backgroundColor: AppColors.redGradient1,
                            radius: 3,
                          ),
                          const SizedBox(width: 10),
                          AppText(
                            text: widget.data == 'terms' ? AppString().endUserLicenseAgreementSemiColun : AppString().privacyPolicySemiColun,
                            color: AppColors.redGradient1,
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: Icon(
                              Icons.close_rounded,
                              color: AppColors.redGradient1,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Html(
                              shrinkWrap: true,
                              data: widget.data == 'terms'
                                  ? profileController.privacyModel.value.termsAndConditions
                                  : profileController.privacyModel.value.policyAndPrivacy,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomButton(
                        onTap: () {
                          if (widget.data == 'terms') {
                            authController.termsAgree.value = true;
                          } else {
                            authController.privacyAgree.value = true;
                          }
                          Get.back();
                        },
                        text: AppString().agreeAndProceed,
                        height: 42.dp,
                        width: 200.dp,
                        color: AppColors.redGradient1,
                        textColor: AppColors.white,
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
