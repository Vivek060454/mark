import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PrivacyPolicy extends StatefulWidget {

  const PrivacyPolicy({
    super.key,

  });

  @override
  PrivacyPolicyState createState() => PrivacyPolicyState();
}

class PrivacyPolicyState extends State<PrivacyPolicy> {
  late WebViewController controller;
  bool loading = true;
  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() async {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted) // Enable JavaScript
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            log("Loading progress: $progress%");
          },
          onPageStarted: (String url) {
            log("Page started loading: $url");
            setState(() {
              loading = true; // Show loading spinner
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

    controller.loadRequest(Uri.parse('widget.url'));
  }



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: AppText(text: 'Privacy Policy'),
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
