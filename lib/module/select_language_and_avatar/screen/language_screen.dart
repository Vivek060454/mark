import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/icon_widget.dart';
import '../controller/select_language_and_avatar_controller.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final SelectLanguageAndAvatarController selectLanguageAndAvatarController =
  Get.find();
  @override
  void initState() {
   selectLanguageAndAvatarController.selectedLanguage.value= AppSharedPreference.getLanguageName??'';
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      selectLanguageAndAvatarController.getLanguageApi();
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
            elevation: 0,
            leading: Align(
              alignment: Alignment.topLeft,
              child: IconWidget(
                onTap: () => Navigator.pop(context),
                image: IconsAsset.back,
                padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
              ),
            ),
            title: AppText(
              text: AppString.language,
              fontSize: 16.dp,
              fontWeight: FontWeight.w400,
              fontFamily: AppString.tcccFontFamilyName,
            ),
          ),
        ),
      ),
body: Padding(
  padding: const EdgeInsets.all(16.0),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
AppText(text: AppString.selectedLanguage,fontSize: 18.dp,fontWeight: FontWeight.w400,fontFamily: AppString.tcccFontFamilyName,color: AppColors.black1TextColor,),
  
  SizedBox(height: 10.dp,),
      
      Container(
        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.lightShadeGreyColor,
          border: Border(bottom: BorderSide(color: AppColors.outlineColor))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(()=>
                AppText(text: selectLanguageAndAvatarController.selectedLanguage.value,fontWeight: FontWeight.w600,fontSize: 16.dp,),

            ),
            IconWidget(image: IconsAsset.check,imageColor: AppColors.greenDarkColor,)
          ],
        ),
      ),


      SizedBox(height: 20.dp,),
      AppText(text: AppString.otherLanguages,fontSize: 18.dp,fontWeight: FontWeight.w400,fontFamily: AppString.tcccFontFamilyName,color: AppColors.black1TextColor,),

      SizedBox(height: 20.dp,),
     Obx(()=>
     selectLanguageAndAvatarController.isLoading.value?CircularLoader():
     Expanded(
       child: CustomListView(listOfData:selectLanguageAndAvatarController.showLanguageModel.value.data??[],
           padding: EdgeInsets.zero,
           itemBuilder: (context,language,index){
             return  MyRippleEffectWidget(

               onTap: (){
                 selectLanguageAndAvatarController.selectedLanguage.value=selectLanguageAndAvatarController.showLanguageModel.value.data?[index].name??'';
               },
               child: Container(
                 padding: EdgeInsets.symmetric(horizontal: 16,vertical: 13),
                 decoration: BoxDecoration(
                     color: AppColors.lightShadeGreyColor,
                     border: Border(bottom: BorderSide(color: AppColors.outlineColor))
                 ),
                 child:    AppText(text: selectLanguageAndAvatarController.showLanguageModel.value.data?[index].name??'',fontWeight: FontWeight.w600,fontSize: 16.dp,),
               ),
             );
           }),
     )
     )
    ],
  ),
),
    );
  }
}
