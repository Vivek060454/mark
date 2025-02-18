import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/icon_widget.dart';
import '../../home/controller/home_controller.dart';
class OuScreenFromProfile extends StatefulWidget {
  const OuScreenFromProfile({super.key});

  @override
  State<OuScreenFromProfile> createState() => _OuScreenFromProfileState();
}

class _OuScreenFromProfileState extends State<OuScreenFromProfile> {
  final HomeController homeController = Get.find();

  @override
  void initState() {
    homeController.selectedOu.value = AppSharedPreference.getOuShortName ?? '';
log('message////${homeController.selectedOu.value}//${AppSharedPreference.getOuShortName ?? ''}');

     super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.getOuApi();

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
            backgroundColor: AppColors.white,
            centerTitle: true,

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
              text: AppString().ou,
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
                text: AppString().selectedOu,
                fontSize: 18.dp,
                fontWeight: FontWeight.w400,
                fontFamily: AppString.tcccFontFamilyName,
                color: AppColors.black1TextColor,
              ),
              SizedBox(
                height: 10.dp,
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                decoration: const BoxDecoration(
                    color: AppColors.lightShadeGreyColor,
                    border: Border(
                        bottom: BorderSide(color: AppColors.outlineColor))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => AppText(
                        text: homeController.selectedOu.value,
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
                text: AppString().otherOu,
                fontSize: 18.dp,
                fontWeight: FontWeight.w400,
                fontFamily: AppString.tcccFontFamilyName,
                color: AppColors.black1TextColor,
              ),
              SizedBox(
                height: 20.dp,
              ),
              Expanded(
                child: homeController.isOuLoading.value
                    ? const Center(child: CircularLoader())
                    : CustomListView(
                        listOfData: homeController.ouModel.value.data ?? [],
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, language, index) {
                          return MyRippleEffectWidget(
                            onTap: homeController.isChangeOuLoading.value
                                ? () {}
                                : () {
                                    homeController.selectedOu.value =
                                        homeController.ouModel.value
                                                .data?[index].acronyms ??
                                            '';
                                    homeController.ouId.value = homeController
                                            .ouModel.value.data?[index].id ??
                                        0;
                                  },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 13),
                              decoration: const BoxDecoration(
                                color: AppColors.lightShadeGreyColor,
                                border: Border(
                                  bottom:
                                      BorderSide(color: AppColors.outlineColor),
                                ),
                              ),
                              child:Obx(()=> Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText(
                                    text:
                                    homeController.ouModel.value.data?[index]
                                        .acronyms ??'',

                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.dp,
                                  ),

                                  homeController.selectedOu.value== homeController.ouModel.value.data?[index]
                                      .acronyms?         Container(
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
                  text: homeController.isChangeOuLoading.value
                      ? AppString().loading
                      : AppString().saveChanges,
                  onTap: homeController.isChangeOuLoading.value
                      ? () {}
                      : () async {
                          homeController.getScoreCardController(
                              homeController.ouId.value, homeController.selectedOu.value);

                          homeController.ouChangeController(
                              id: homeController.ouId.value ?? 0);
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
