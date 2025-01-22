import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../controller/profile_controller.dart';

class PrivacyPolicy extends StatefulWidget {

  const PrivacyPolicy({
    super.key,

  });

  @override
  PrivacyPolicyState createState() => PrivacyPolicyState();
}

class PrivacyPolicyState extends State<PrivacyPolicy> {
  final ProfileController profileController = Get.put(ProfileController());

  late WebViewController controller;
  bool loading = true;
  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() async {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            log("Loading progress: $progress%");
          },
          onPageStarted: (String url) {
            log("Page started loading: $url");
            setState(() {
              loading = true;
            });
          },
          onPageFinished: (url) async {
            log("Page finished loading: $url");
            setState(() {
              loading = false;
            });
          },
          onHttpError: (HttpResponseError error) {
          },
          onWebResourceError: (WebResourceError error) {
            log('WebResourceError: ${error.description}');
          },
        ),
      );

    controller.loadRequest(Uri.parse(profileController.policy.value));
  }



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          centerTitle: true,
          title: AppText(text: profileController.policyName.value),
          leading: MyRippleEffectWidget(
              onTap: (){
                Get.back();
              },
              child: Icon(Icons.arrow_back_ios,color: AppColors.black,)),
        ),
        body: Stack(
          children: [
            WebViewWidget(
              controller: controller,
            ),
            if (loading)
              const CircularLoader()
          ],
        ),
      ),
    );
  }
}
