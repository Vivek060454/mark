import 'dart:developer';

import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/authentication/controller/resgister_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';

import '../../../helper/snackbar_helper.dart';
import '../../../utils/assets.dart';
import '../../../utils/navigation/navigation.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/ripple_effect_widget.dart';

class SelectRoleScreen extends StatefulWidget {
  const SelectRoleScreen({super.key});

  @override
  State<SelectRoleScreen> createState() => _SelectRoleScreenState();
}

class _SelectRoleScreenState extends State<SelectRoleScreen> {
  final RegisterControllerController registerControllerController = Get.find();
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';
  late CrispConfig config;

  @override
  void initState() {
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
  void dispose() {
    registerControllerController.clearAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final RegisterControllerController controller = Get.find();

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.04,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: AppText(
                            text: AppString().chooseYourRole,
                            color: AppColors.shadeGrey1Color,
                            fontWeight: FontWeight.w600,
                            fontSize: 22.dp,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            fontFamily: AppString.tcccFontFamilyName,
                          ),
                        ),
                        MyRippleEffectWidget(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: IconWidget(image: IconsAsset.cancel))
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.005,
                    ),

                    AppText(
                      text: AppString().getStartedWithMARK,
                      color: AppColors.black1TextColor,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.dp,
                      fontFamily: AppString.tcccFontFamilyName,
                    ),
                    // RichText(
                    //   text: TextSpan(
                    //     text: "One last step and you're ready to explore to ",
                    //     style: TextStyle(
                    //       fontSize: 14.dp,
                    //       fontWeight: FontWeight.w400,
                    //
                    //       fontFamily: "OpenSans",
                    //       letterSpacing: 0.5,
                    //       color: AppColors.black1TextColor,
                    //     ),
                    //     children: <TextSpan>[
                    //       TextSpan(
                    //         text: "KO MARK!",
                    //         style: TextStyle(
                    //           fontSize: 14.dp,
                    //           fontWeight: FontWeight.w700,
                    //           fontFamily: "OpenSans",
                    //           letterSpacing: 0.5,
                    //           color: AppColors.black1TextColor,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
              SizedBox(
                height: height * 0.68,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Grey Container (Initially on Top)
                    Obx(
                      () => AnimatedPositioned(
                        duration: const Duration(milliseconds: 500),
                        top: controller.isGreyOnTop.value
                            ? height * 0.32
                            : height * 0.1,
                        child: GestureDetector(
                          onTap: () {
                            log("${controller.isGreyOnTop.value ? 2 : 3}");
                            if (controller.isGreyOnTop.value) {
                              registerControllerController.roleId.value = 2;
                            } else {
                              registerControllerController.roleId.value = 3;
                            }
                            controller.isGreyOnTop.value =
                                !controller.isGreyOnTop.value;
                          },
                          child: _buildContainer(
                            height: height,
                            width: width,
                            mainColor: AppColors.grey.withOpacity(0.5),
                            isTopContainer: true,
                            isGreyOnTop: controller.isGreyOnTop.value,
                            headerText: !controller.isGreyOnTop.value
                                ? AppString().markParticipant
                                : AppString().markRouteLeader,
                            padding: controller.isGreyOnTop.value
                                ? EdgeInsets.only(top: height * 0.11)
                                : EdgeInsets.only(bottom: height * 0.11),
                            detail: !controller.isGreyOnTop.value?AppString()
                                .weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther:
                            AppString().forThoseLeadingTeamAndHostingQRCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams
                          ),
                        ),
                      ),
                    ),

                    // Red (or Yellow) Container (Initially on Bottom)
                    Obx(
                      () => AnimatedPositioned(
                        duration: const Duration(milliseconds: 500),
                        top: controller.isGreyOnTop.value
                            ? height * 0.1
                            : height * 0.32,
                        child: GestureDetector(
                          onTap: () {
                            // Print "Tapped" for colored container tap
                            print("Tapped");
                          },
                          child: _buildContainer(
                            height: height,
                            width: width,
                            detail: !controller.isGreyOnTop.value?AppString().forThoseLeadingTeamAndHostingQRCodeToLetOthersJoinTheirTeamOurBottlingPartnerSalesTeams:AppString()
                                .weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther,

                            mainColor: controller.isGreyOnTop.value
                                ? AppColors.redGradient1
                                : AppColors.lightOrangeGradient3,
                            isTopContainer: false,
                            isGreyOnTop: controller.isGreyOnTop.value,
                            headerText: !controller.isGreyOnTop.value
                                ? AppString().markRouteLeader
                                : AppString().markParticipant,
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.02,
              ),
              Row(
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
                      onTap: registerControllerController
                              .isORegisterLoading.value
                          ? () {}
                          : () {
                              if (registerControllerController.roleId.value ==
                                  0) {
                              } else {
                                registerControllerController.registeredController(
                                    firstName: registerControllerController
                                        .firstName.value.text,
                                    lastname: registerControllerController
                                        .lastName.value.text,
                                    roleId: registerControllerController
                                        .roleId.value,
                                    countryId: registerControllerController
                                        .countryId.value,
                                    email: registerControllerController
                                        .registerIdEmail.value.text,
                                    phoneCode: registerControllerController
                                        .dialCode.value,
                                    mobile: registerControllerController
                                        .registerIdPhone.value.text);
                              }
                            },
                      text: AppString().next,
                      height: 42.dp,
                      color:
                          registerControllerController.isORegisterLoading.value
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
        ),
      ),
    );
  }
}

Widget _buildContainer({
  required double height,
  required double width,
  required Color mainColor,
  required bool isTopContainer,
  required bool isGreyOnTop,
  required String headerText,
  required EdgeInsets padding,
  required String detail,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(30),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      height: height * 0.36,
      width: width,
      decoration: BoxDecoration(
        color: mainColor,
        borderRadius: BorderRadius.circular(36),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Center(
              child: Padding(
                padding: padding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        headerText,
                        key: ValueKey<String>(headerText),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.white,
                          fontFamily: AppString.tcccFontFamilyName,
                          fontSize: 18.dp,
                          fontWeight: FontWeight.w600,

                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),

                      child: AppText(
                        key: ValueKey<String>(detail),
                        text: detail,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,

                        color: AppColors.white,
                        fontSize: 14.dp,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.center,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            bottom: 0,
            left: !isTopContainer
                ? (isGreyOnTop ? 0 : width * 0.75)
                : (isGreyOnTop ? width * 0.75 : 0),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: isTopContainer
                    ? AppColors.grey
                    : (!isGreyOnTop
                        ? AppColors.redGradient1
                        : AppColors.lightOrangeGradient3),
                borderRadius: BorderRadius.only(
                  topLeft: isTopContainer
                      ? (isGreyOnTop
                          ? const Radius.circular(300)
                          : const Radius.circular(0))
                      : (isGreyOnTop
                          ? const Radius.circular(0)
                          : const Radius.circular(300)),
                  topRight: isTopContainer
                      ? (isGreyOnTop
                          ? const Radius.circular(0)
                          : const Radius.circular(300))
                      : (isGreyOnTop
                          ? const Radius.circular(300)
                          : const Radius.circular(0)),
                  bottomLeft: isTopContainer
                      ? (isGreyOnTop
                          ? const Radius.circular(0)
                          : const Radius.circular(300))
                      : (isGreyOnTop
                          ? const Radius.circular(0)
                          : const Radius.circular(0)),
                  bottomRight: isTopContainer
                      ? (isGreyOnTop
                          ? const Radius.circular(0)
                          : const Radius.circular(0))
                      : (isGreyOnTop
                          ? const Radius.circular(0)
                          : const Radius.circular(0)),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
