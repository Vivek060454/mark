import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/id_name_model.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/drop_down_with_search.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';

class SelectLanguageScreen extends StatefulWidget {
  const SelectLanguageScreen({super.key});

  @override
  State<SelectLanguageScreen> createState() => _SelectLanguageScreenState();
}

class _SelectLanguageScreenState extends State<SelectLanguageScreen> {
  final SelectLanguageAndAvatarController _languageController = Get.find();
  late CrispConfig config;
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _languageController.selectLanguage.value = '';
    _languageController.selectLanguageCode.value = '';
    config = CrispConfig(
      websiteID: websiteID,
      user: User(
          // email: AppSharedPreference.getEmail,
          // nickName: AppSharedPreference.getUserName,
          ),
    );
    apiCall();
  }

  apiCall() async {
    await _languageController.getLanguageApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
          child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.08),
                    child: SvgPicture.asset(
                      LineAsset.step,
                      width: MediaQuery.of(context).size.width,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4.h),
                        Center(
                            child: IconWidget(
                          image: IconsAsset.selectLanguage,
                          height: MediaQuery.of(context).size.height * 0.3,
                          width: MediaQuery.of(context).size.width,
                        )

                            // Image.asset(
                            //   IconsAsset.selectLanguage,
                            //   scale: 4.5,
                            // ),
                            ),
                        SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                        AppText(
                          text: AppString().whichLanguageWouldYouLikeToUse,
                          fontSize: 16.dp,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppString.tcccFontFamilyName,
                          color: AppColors.blackTabHeading,
                        ),
                        SizedBox(height: 3.h),
                        Obx(
                          () => _languageController.isLoading.value
                              ? const CircularLoader()
                              : searchDropDown(
                                  hintText: AppString().selectLanguage,
                                  dropDownList: _languageController.languageList,
                                  selectedValue: _languageController.selectLanguage,
                                  onChanged: (IdNamePair? val) async {
                                    if (val == null) {
                                      _languageController.selectLanguage.value = '';
                                      _languageController.selectLanguageCode.value = '';
                                    } else {
                                      _languageController.selectLanguage.value = val.name ?? '';
                                      _languageController.selectLanguageCode.value = val.slung ?? '';
                                    }
                                  },
                                ),
                        ),
                        SizedBox(height: 2.h),
                        AppText(
                          text: AppString().youCanUpdateThisLaterInProfileSettings,
                          fontSize: 14.dp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.disableText,
                          fontStyle: FontStyle.italic,
                        ),
                        const Spacer(),
                        Obx(
                          () => Row(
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
                                child: CustomButtonWithNextIcon(
                                  onTap: _languageController.isUploadLoading.value
                                      ? () {}
                                      : () async {
                                          if (_languageController.selectLanguageCode.value == '') {
                                            AppSnackBar.showSnackBar(
                                                message: AppString().pleaseSelectLanguage,
                                                title: AppString().errorWord);
                                          } else {
                                            await _languageController.changeLanguageController(
                                              languageSlung: _languageController.selectLanguageCode.value,
                                            );
                                          }
                                        },
                                  text: _languageController.isUploadLoading.value
                                      ? AppString().loading
                                      : AppString().next,
                                  color: _languageController.selectLanguageCode.value.isNotEmpty
                                      ? AppColors.redGradient1
                                      : AppColors.disableButton,
                                  textColor: _languageController.selectLanguageCode.value.isNotEmpty
                                      ? AppColors.white
                                      : AppColors.disableText,
                                  iconColor: _languageController.selectLanguageCode.value.isNotEmpty
                                      ? AppColors.white
                                      : AppColors.disableText,
                                  height: 42.dp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
