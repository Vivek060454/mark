
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../helper/date_formatter.dart';
import '../../helper/snackbar_helper.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../utils/strings_utils.dart';
import '../../widgets/app_text.dart';
import '../../widgets/image _view_widget.dart';
import '../../widgets/tag_line_loader.dart';
import '../home/service/home_service.dart';
import '../home/widget/menu_option_widget.dart';
import 'controller/connect_hub_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ConnectHubDetail extends StatefulWidget {
  final int id;

  const ConnectHubDetail({super.key, required this.id});

  @override
  State<ConnectHubDetail> createState() => _ConnectHubDetailState();
}

class _ConnectHubDetailState extends State<ConnectHubDetail> {
  final ConnectHubController connectHubController = Get.put(ConnectHubController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      connectHubController.getConnectHubDetailsController(widget.id);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            title: AppText(
              text: AppString().details,
              fontSize: 19.dp,
              fontWeight: FontWeight.w600,
              fontFamily: AppString.tcccFontFamilyName,
              color: AppColors.blackTextColor,
            ),
            leadingWidth: 30.dp,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                fit: BoxFit.scaleDown,
                IconsAsset.back,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Obx(
                () {

              final fileType = connectHubController.connectHubDetailModel.value.data?.file ??
                  '';

              final isImage =
                  fileType.toLowerCase().contains('.png') ||
                      fileType.toLowerCase().contains('.jpg') ||
                      fileType.toLowerCase().contains('.jpeg') ||
                      fileType.toLowerCase().contains('.svg') ||
                      fileType.toLowerCase().contains('.jfif');

              final isVideo =
                  fileType.toLowerCase().contains('.mp4') ||
                      fileType.toLowerCase().contains('.mkv') ||
                      fileType.toLowerCase().contains('.mov') ||
                      fileType.toLowerCase().contains('.webm');
              return SingleChildScrollView(
                child: connectHubController.isConnectHubDetailLoading.value
                    ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    children: [
                      Shimmer.fromColors(
                        baseColor: AppColors.containerBgColor,
                        highlightColor: AppColors.containerBgColor.withOpacity(0.1),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 200.dp,
                              width: MediaQuery.of(context).size.width,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primaryColor1,
                                    AppColors.lightOrangeColor,
                                    AppColors.darkOrangeColor,
                                    AppColors.dashboardColor
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              height: 8.dp,
                              width: MediaQuery.of(context).size.width,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primaryColor1,
                                    AppColors.lightOrangeColor,
                                    AppColors.darkOrangeColor,
                                    AppColors.dashboardColor
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              height: 8.dp,
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primaryColor1,
                                    AppColors.lightOrangeColor,
                                    AppColors.darkOrangeColor,
                                    AppColors.dashboardColor
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  height: 25.dp,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    gradient: const LinearGradient(
                                      colors: [
                                        AppColors.primaryColor1,
                                        AppColors.lightOrangeColor,
                                        AppColors.darkOrangeColor,
                                        AppColors.dashboardColor
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 15.dp,
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  height: 25.dp,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    gradient: const LinearGradient(
                                      colors: [
                                        AppColors.primaryColor1,
                                        AppColors.lightOrangeColor,
                                        AppColors.darkOrangeColor,
                                        AppColors.dashboardColor
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    isImage||isVideo?    AspectRatio(
                      aspectRatio: 14 / 9,
                      child: ImageView(
                        // height: 400.h,
                        size: size,
                        image: connectHubController.connectHubDetailModel.value.data?.file ?? '',
                        play: (connectHubController.connectHubDetailModel.value.data?.file ?? '').toLowerCase().endsWith('.mp4') ||
                            (connectHubController.connectHubDetailModel.value.data?.file ?? '').toLowerCase().endsWith('.mkv') ||
                            (connectHubController.connectHubDetailModel.value.data?.file ?? '').toLowerCase().endsWith('.mov') ||
                            (connectHubController.connectHubDetailModel.value.data?.file ?? '').toLowerCase().endsWith('.webm'),
                      ),
                    ): MyRippleEffectWidget(
                      onTap: () async {
                        Uri uri = Uri.parse(connectHubController.connectHubDetailModel.value.data?.file ?? '');
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri, mode: LaunchMode.inAppWebView);
                        } else {
                          AppSnackBar.showSnackBar(
                            title: "Error",
                            message: "Could not launch URL.",
                            backgroundColor: AppColors.red,
                          );
                        }
                      },
                      child: Container(
                        height: 200.dp,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColors.outlineColor),
                            borderRadius: BorderRadius.circular(8)),
                        child: Center(
                          child: Container(

                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.redLightShadeColor,
                            ),
                            child:  const IconWidget(
                              // height: 32.dp,width: 32.dp,
                              image: IconsAsset.file,

                              padding: EdgeInsets.all(30),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.dp,
                    ),
                    Table(
                      columnWidths: const {0: FlexColumnWidth(8), 1: FlexColumnWidth(2)},
                      children: [
                        TableRow(children: [
                          AppText(
                            text: connectHubController.connectHubDetailModel.value.data?.headline ?? '',
                            fontSize: 16.dp,
                            fontWeight: FontWeight.w400,
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: MyRippleEffectWidget(
                              onTap: () {
                                downloadAndShareImage(
                                    connectHubController.connectHubDetailModel.value.data?.file ?? '',
                                    connectHubController.connectHubDetailModel.value.data?.headline ?? '',
                                    '',
                                    connectHubController.connectHubDetailModel.value.data?.id ?? 0,

                                    true,"connectHub"
                                );
                              },
                              child: Container(
                                margin: const EdgeInsets.only(top: 6),
                                decoration:
                                const BoxDecoration(shape: BoxShape.circle, color: AppColors.outlineColor),
                                child: IconWidget(
                                  image: IconsAsset.share2,
                                  imageColor: AppColors.primaryColor1,
                                  padding: const EdgeInsets.all(11),
                                  height: 16.dp,
                                  width: 16.dp,
                                ),
                              ),
                            ),
                          )
                        ])
                      ],
                    ),
                    AppText(
                      text:

                      AppDateFormatter()
                          .calculateDaysToGoFor(
                          connectHubController.connectHubDetailModel.value.data?.createdAt
                              .toString() ??
                              ''),

                      // connectHubController.connectHubDetailModel.value.data?.createdAt
                      //         .toString()
                      //         .substring(1, 10) ??
                      //     '',
                      fontWeight: FontWeight.w400,
                      fontSize: 11.dp,
                      color: AppColors.black1TextColor,
                    ),
                    SizedBox(
                      height: 10.dp,
                    ),

                    Html(data:  connectHubController.connectHubDetailModel.value.data?.description ?? '',
                      onLinkTap: (url, _, __) {
                        if (url != null) {
                          Get.to(() => WebViewPage(url: url,name: connectHubController.connectHubDetailModel.value.data?.headline ?? '',)); // Open in a different WebView page
                          // launchUrl(Uri.parse(url), mode: LaunchMode.platformDefault);
                        }
                      },
                    )
                  ],
                ),
              );},
          )),
    );
  }
}



class WebViewPage extends StatefulWidget {
  final String url;
  final String name;
  const WebViewPage({super.key, required this.url, required this.name});

  @override
  _WebViewPageState createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  final RxBool isLoading = true.obs;
  final RxBool shouldOpenExternally = false.obs;
  late WebViewController controller;

  @override
  void initState() {
    super.initState();
    _checkUrl(widget.url);
  }

  Future<void> _checkUrl(String url) async {
    Uri uri = Uri.parse(url);

    if (uri.path.toLowerCase().endsWith(".pdf")) {
      url = "https://docs.google.com/gview?embedded=true&url=$url";
    }

    if (uri.scheme != 'http' && uri.scheme != 'https') {
      shouldOpenExternally.value = true;
      _launchExternal(url);
      return;
    }

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => isLoading.value = true,
          onProgress: (progress) {
            if (progress == 100) isLoading.value = false;
          },
          onPageFinished: (_) => isLoading.value = false,
          onWebResourceError: (error) {
            shouldOpenExternally.value = true;
            _launchExternal(url);
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  Future<void> _launchExternal(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      print("Could not launch $url");
    }
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.dp),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppBar(
              elevation: 0,
              backgroundColor: AppColors.white,
              title: AppText(
                text: widget.name,
                fontSize: 19.dp,
                fontWeight: FontWeight.w600,
                fontFamily: AppString.tcccFontFamilyName,
                color: AppColors.blackTextColor,
              ),
              leadingWidth: 30.dp,
              leading: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset(
                  fit: BoxFit.scaleDown,
                  IconsAsset.back,
                ),
              ),
            ),
          ),
        ),
      body: Obx(() {
        if (shouldOpenExternally.value) {
          return const Center(child: CircularLoader());
        }
        return Stack(
          children: [
            WebViewWidget(controller: controller),
            if (isLoading.value) const Center(child: CircularLoader()),
          ],
        );
      }),
    );
  }
}


