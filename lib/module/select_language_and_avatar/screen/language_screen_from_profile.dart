import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/bottom_navigation_bar/controller/bottom_nav_controller.dart';
import 'package:mark_app/module/home/controller/type_animation_controller.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/icon_widget.dart';
import '../controller/select_language_and_avatar_controller.dart';

class LanguageScreenFromProfile extends StatefulWidget {
  const LanguageScreenFromProfile({super.key});

  @override
  State<LanguageScreenFromProfile> createState() => _LanguageScreenFromProfileState();
}

class _LanguageScreenFromProfileState extends State<LanguageScreenFromProfile> {
  final SelectLanguageAndAvatarController selectLanguageAndAvatarController = Get.find();
  final BottomNavController bottomNavController = Get.find();
  final TypingController typingController = Get.find();

  @override
  void initState() {
    selectLanguageAndAvatarController.selectedLanguage.value = AppSharedPreference.getLanguageName ?? '';
    selectLanguageAndAvatarController.selectedLanguageCode.value = AppSharedPreference.getLanguageCode ?? '';
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      selectLanguageAndAvatarController.getLanguageApi(onboardPage: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: AppBar(
            centerTitle: true,

            backgroundColor: AppColors.white,
            elevation: 0,
            leadingWidth: 30,
            leading: MyRippleEffectWidget(
              onTap: () => Navigator.pop(context),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.08,
                child: SvgPicture.asset(
                  fit: BoxFit.scaleDown,
                  IconsAsset.back,

                ),
              ),
            ),
            title: AppText(
              text: AppString().language,
              fontSize: 16.dp,
              fontWeight: FontWeight.w400,
              fontFamily: AppString.tcccFontFamilyName,
            ),
          ),
        ),
      ),
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: AppString().selectedLanguage,
                fontSize: 18.dp,
                fontWeight: FontWeight.w400,
                fontFamily: AppString.tcccFontFamilyName,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                color: AppColors.black1TextColor,
              ),
              SizedBox(
                height: 10.dp,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                decoration: const BoxDecoration(
                    color: AppColors.lightShadeGreyColor,
                    border: Border(bottom: BorderSide(color: AppColors.outlineColor))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => AppText(
                        text: selectLanguageAndAvatarController.selectedLanguage.value,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.dp,
                      ),
                    ),
                    IconWidget(
                      image: IconsAsset.check,
                      imageColor: AppColors.greenDarkColor,
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20.dp,
              ),
              AppText(
                text: AppString().otherLanguages,
                fontSize: 18.dp,
                fontWeight: FontWeight.w400,
                fontFamily: AppString.tcccFontFamilyName,
                color: AppColors.black1TextColor,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              SizedBox(
                height: 20.dp,
              ),
              Expanded(
                child: selectLanguageAndAvatarController.isLoading.value
                    ? const Center(child: CircularLoader())
                    : CustomListView(
                        listOfData: selectLanguageAndAvatarController.showLanguageModel.value.data ?? [],
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, language, index) {
                          return MyRippleEffectWidget(
                            onTap: selectLanguageAndAvatarController.isUploadLoading.value
                                ? () {}
                                : () {
                                    selectLanguageAndAvatarController.selectedLanguage.value =
                                        selectLanguageAndAvatarController.showLanguageModel.value.data?[index].name ??
                                            '';
                                    selectLanguageAndAvatarController.selectedLanguageCode.value =
                                        selectLanguageAndAvatarController.showLanguageModel.value.data?[index].code ??
                                            '';
                                  },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                              decoration: const BoxDecoration(
                                color: AppColors.lightShadeGreyColor,
                                border: Border(
                                  bottom: BorderSide(color: AppColors.outlineColor),
                                ),
                              ),
                              child:Obx(()=> Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText(
                                    text: selectLanguageAndAvatarController.showLanguageModel.value.data?[index].name ?? '',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.dp,
                                  ),
                                  selectLanguageAndAvatarController.selectedLanguage.value== selectLanguageAndAvatarController.showLanguageModel.value.data?[index].name?         Container(
                                    height: 8.dp,
                                    width: 8.dp,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.greenDarkColor
                                    ),
                                  ):Container()
                                ],
                              ),)
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 20),
              Center(
                child: CustomButton(
                  width: 60.w,
                  text: selectLanguageAndAvatarController.isUploadLoading.value
                      ? AppString().loading
                      : AppString().saveChanges,
                  onTap: selectLanguageAndAvatarController.isUploadLoading.value
                      ? () {}
                      : () async {
                          // if (selectLanguageAndAvatarController.selectedLanguageCode.value !=
                          //     (AppSharedPreference.getLanguageCode ?? '')) {
                          //   AppSnackBar.showSnackBar(message: 'Please select Language', title: 'Error');
                          // } else {
                            await selectLanguageAndAvatarController.changeLanguageController(
                              languageSlung: selectLanguageAndAvatarController.selectedLanguageCode.value,
                              languageName: selectLanguageAndAvatarController.selectedLanguage.value,
                              navigation: false,
                            );
                             bottomNavController.updateBottomTabNames();
                            typingController.hintTexts.clear();
                            typingController.hintTexts.add("${AppString().whatOnYourMind}...");
                            typingController.hintTexts.add('${AppString().shareItWithEveryone}...');
                          // }
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
