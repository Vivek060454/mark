import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../utils/assets.dart';
import '../controller/profile_controller.dart';

class PrivacyPolicy extends StatefulWidget {

  const PrivacyPolicy({
    super.key,

  });

  @override
  PrivacyPolicyState createState() => PrivacyPolicyState();
}

class PrivacyPolicyState extends State<PrivacyPolicy> {
  final ProfileController profileController = Get.find();

  late WebViewController controller;
  bool loading = true;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());

  }
apiCall()async{
  await profileController.privacyApi();
}



  @override
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,

        appBar: AppBar(
          backgroundColor: AppColors.white,
          centerTitle: true,

          elevation: 0,
          // centerTitle: true,
          title: AppText(text: profileController.policyName.value.capitalize??'',fontWeight: FontWeight.bold,fontSize: 16.dp,),
          leading:MyRippleEffectWidget(
            onTap: () => Navigator.pop(context),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.08,
              child: SvgPicture.asset(
                fit: BoxFit.scaleDown,
                IconsAsset.back,

              ),
            ),
          ),
        ),
        body: Obx(() {
          if (profileController.privacyLoading.value) {
            return const CircularLoader();
          }

          String? contentToShow;
          if (profileController.policyName.value ==  AppString().privacyPolicyCaps) {
            contentToShow = profileController.privacyModel.value.policyAndPrivacy;
          }
          else if(profileController.policyName.value ==  AppString().tnc){
            contentToShow = profileController.privacyModel.value.termsAndConditions;
          }
          else if(profileController.policyName.value ==  AppString().disclaimer){
            contentToShow = profileController.privacyModel.value.disclaimer;
          }
          else {
            contentToShow = '';
          }

          if (contentToShow == null || contentToShow.isEmpty) {
            contentToShow = 'No data Found';
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(child: Html(data: contentToShow,
              onLinkTap: (url, _, __) {
                if (url != null) {
                  launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                }
              },
            )),
          );
        }),
      ),
    );
  }

}
