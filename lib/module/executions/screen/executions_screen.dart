import 'dart:async';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/post_list_model.dart';
import 'package:mark_app/module/executions/controller/executions_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/grid_view.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../../helper/check_internet_connection.dart';
import '../../../helper/number_formatter.dart';
import '../../../helper/shared_preference.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../model/gallery_model.dart';
import '../../../model/hashtag_model.dart';
import '../../../model/ou_model.dart';
import '../../../utils/assets.dart';
import '../../../widgets/icon_widget.dart';
import '../../home/controller/home_controller.dart';
import '../../home/post_detail.dart';
import '../../home/service/home_service.dart';
import '../../home/widget/comment_widget.dart';
import '../../home/widget/menu_option_widget.dart';
import '../../home/widget/post_like_widget.dart';
import '../../home/widget/rotated_dotted_circular_image.dart';
import 'animate_circle.dart';

class ExecutionsScreen extends StatefulWidget {
  const ExecutionsScreen({super.key});

  @override
  State<ExecutionsScreen> createState() => _ExecutionsScreenState();
}

class _ExecutionsScreenState extends State<ExecutionsScreen> {
  final ExecutionsController executionsController = Get.find();
  final GlobalKey appBarKey = GlobalKey();
  TextEditingController serach = TextEditingController();
  final HomeController homeController = Get.find();
  final GlobalKey _photoFilterKey = GlobalKey();
  bool isNewUser = AppSharedPreference.getExecutionTutorialDone ?? false;

  Timer? _debounce;
  final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _isListening = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (executionsController.galleryHasMoreData.value &&
            !executionsController.isGalleryLoading.value) {
          executionsController.getGalleryApi(
            page: executionsController.galleryCurrentPage.value,
            selectedHashtag: executionsController.selectedHashtagIndexOu.value,
            selectedIndexOfOu: executionsController.selectedIndexOu.value,
            selectedHashtagDays:
                executionsController.selectedHashtagIndexDaysOu.value,
            type: executionsController.selectedQuery.value,
            query: serach.text,
          );
        }
      }
    });
    apiCall();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {});
      }
      if (!isNewUser) {
      Future.delayed(const Duration(milliseconds: 300), showExecutionTutorial);
      }
    });
  }

  void showExecutionTutorial() {
    debugPrint("Showing tutorial");
    final targets =
        ExecutionTutorialHelper.createTargets(photoFilterKey: _photoFilterKey);

    ExecutionTutorialHelper.showTutorial(context, targets);
  }

  Future<void> _startListening() async {
    // Request microphone permission
    var status = await Permission.microphone.request();

    if (status.isDenied) {
      _showPermissionDialog(

        AppString().microphonePermissionDenied,
        AppString().pleaseAllowMicrophoneAccessToUseVoiceSearch,
      );
      return;
    }

    if (status.isPermanentlyDenied) {
      _showPermissionDialog(
        AppString().microphonePermissionPermanentlyDenied,
        AppString().goToSettingsAndEnableMicrophoneAccess,
        openSettings: true,
      );
      return;
    }

    // Initialize speech recognition
    bool available = await _speechToText.initialize(
      onStatus: (status) => log('Speech status: $status'),
      onError: (error) => log('Speech error: $error'),
    );

    if (available) {
      setState(() => _isListening = true);

      _showListeningDialog("${AppString().listening}", "${AppString().yourMicrophoneIsNowActive}...");

      _speechToText.listen(
        onResult: (result) {
          log("Recognized words: ${result.recognizedWords}");
          setState(() {
            serach.text = result.recognizedWords;
            _performSearch(serach.text);
          });
          _closeListeningDialog();
        },
      );

      // ⏳ Automatically stop listening after 5 seconds
      Future.delayed(const Duration(seconds: 5), () {
        if (_isListening) {
          _stopListening();
        }
      });
    } else {
      _showListeningDialog(
        AppString().microphoneDisabled,
        AppString().unableToStartSpeechRecognitionPleaseCheckYourDevice,
      );
    }
  }

  void _stopListening() {
    setState(() => _isListening = false);
    _speechToText.stop();

    // _showListeningDialog("Speech Stopped", "The microphone is now turned off.");

    Future.delayed(const Duration(seconds: 2), _closeListeningDialog);
  }

  void _performSearch(String query) {
    executionsController.getGalleryApi(
      page: 1,
      selectedHashtag: executionsController.selectedHashtagIndexOu.value,
      selectedIndexOfOu: executionsController.selectedIndexOu.value,
      selectedHashtagDays:
      executionsController.selectedHashtagIndexDaysOu.value,
      type: executionsController.selectedQuery.value,
      query: serach.text,
    );
  }

  // Dialog for permission issues
  void _showPermissionDialog(String title, String message,
      {bool openSettings = false}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (openSettings) openAppSettings();
            },
            child: Text(openSettings ? "${AppString().openSettings}" : "${AppString().oK}"),
          ),
        ],
      ),
    );
  }

  void _showListeningDialog(String title, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 5,
          child: Container(
            padding: const EdgeInsets.all(20),
            color: _isListening ? Colors.green[200] : Colors.red[200],
            // Green if listening, Red if not
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                    alignment: Alignment.topRight,
                    child: IconWidget(
                      image: IconsAsset.cancel,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    )),
                Icon(
                  _isListening ? Icons.mic : Icons.mic_off,
                  size: 50,
                  color: _isListening ? Colors.green[900] : Colors.red[900],
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _isListening ? Colors.green[900] : Colors.red[900],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: _isListening ? Colors.green[900] : Colors.red[900],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _closeListeningDialog() {
    if (Navigator.canPop(context)) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _speechToText.stop();
    ExecutionTutorialHelper.dispose(); // Dispose tutorial when leaving screen

    super.dispose();
  }

  Future<void> apiCall() async {
    // await executionsController.getGalleryApi(
    //     loading: executionsController.isGalleryApiCalled.value == 0,
    //     selectedIndexOfOu: executionsController.selectedIndexOu.value,
    //     selectedHashtag: executionsController.selectedHashtagIndexOu.value,
    //
    //     page: 1);
    executionsController.isGalleryOnceLoading.value = true;
    await executionsController.getOuApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize:
            Size.fromHeight(MediaQuery.of(context).size.height * 0.07),
        child: AppBar(
          key: appBarKey,
          elevation: 0,
          actions: const [MenuOption()],
          backgroundColor: AppColors.white,
          leadingWidth: MediaQuery.of(context).size.width * 0.15,
          title: SizedBox(
              height: 45.dp,
              child: TextField(
                controller: serach,
                onChanged: (val) => _performSearch(val),
                decoration: InputDecoration(
                  hintText: AppString().searchByOUCountryAndHashtag,

                  // hintText: "Search for “your city",
                  fillColor: AppColors.lightShadeGreyColor,
                  filled: true,
                  prefixIcon: MyRippleEffectWidget(
                    // _isListening ? _stopListening :
                    onTap: _startListening,
                    child: const IconWidget(
                      image: IconsAsset.mic,
                      padding: EdgeInsets.all(13),
                    ),
                  ),
                  contentPadding: const EdgeInsets.only(top: 2),
                  suffixIcon: const Padding(
                    padding: EdgeInsets.all(6.0),
                    child: IconWidget(
                      image: IconsAsset.search,
                      padding: EdgeInsets.all(9),
                      backgroundColor: AppColors.primaryColor1,
                      borderRadius: 90,
                    ),
                  ),
                  border: InputBorder.none,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              )),
        ),
      ),
      body: Obx(
        () => Stack(
          children: [
            RefreshIndicator(
              onRefresh: apiCall,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16.0,
                  right: 0,
                  top: 8,
                  bottom: 0.dp,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => executionsController.isOuLoading.value
                        ? const SizedBox()
                        : (executionsController.ouModel.value.data ?? [])
                                .isEmpty
                            ? const SizedBox()
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      right: 16.0,
                                    ),
                                    child: Row(
                                      // mainAxisAlignment:
                                      //     MainAxisAlignment.center,
                                      children: [

                                        Flexible(
                                          child: AppText(
                                            text: AppString().oUs,
                                            fontSize: 14.dp,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.black1TextColor,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 8.dp,
                                        ),
                                        Expanded(
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(left: 5),
                                            child: Container(
                                                height: 1.dp,
                                                color: AppColors
                                                    .outlineColor // Line color
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.14,
                                    child: Row(
                                      children: [
                                        Padding(
                                            padding: const EdgeInsets.only(
                                                right: 16, top: 10, bottom: 10),
                                            child: Obx(
                                              () => MyRippleEffectWidget(
                                                onTap: () {
                                                  executionsController
                                                      .selectedIndexOu
                                                      .value = 0;
                                                  executionsController
                                                      .selectedHashtagIndexDaysOu
                                                      .value = -1;
                                                  executionsController
                                                      .selectedHashtagIndexOu
                                                      .value = -1;
                                                  executionsController
                                                      .selectedQuery.value = '';

                                                  serach.text = '';

                                                  executionsController
                                                      .getHashTagApi(0);
                                                },
                                                child: Opacity(
                                                  opacity: executionsController
                                                              .selectedIndexOu
                                                              .value ==
                                                          0
                                                      ? 1.0
                                                      : 0.3,
                                                  child: Container(
                                                    width:MediaQuery.of(
                                                        context)
                                                        .size
                                                        .width *
                                                        0.19 ,
                                                    padding:
                                                        const EdgeInsets.all(4),
                                                    //       decoration: BoxDecoration(
                                                    //           borderRadius:
                                                    //               BorderRadius.circular(8),
                                                    //           // border: executionsController.selectedIndexOu.value ==ou.id
                                                    //           //     ? Border.all(
                                                    //           //         color: AppColors
                                                    //           //             .outlineColor)
                                                    //           //     : null
                                                    // ),
                                                    child: Column(
                                                      children: [
                                                        IconWidget(
                                                          image: IconsAsset
                                                              .global1,
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.07,
                                                        ),

                                                        // squareNetworkCacheImgWidget(
                                                        //   fit: BoxFit.contain,
                                                        //   imageUrl:
                                                        //   ou.image ?? '',
                                                        //   height: MediaQuery.of(context).size.height * 0.07,),
                                                        SizedBox(
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.01,

                                                        ),
                                                        AppText(
                                                          text:AppString().global,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 12.dp,
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                          color:
                                                              AppColors.black,
                                                          textAlign: TextAlign.center,
                                                          // Default to black
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )),
                                        Expanded(
                                          child: CustomListView<OuList>(
                                            scrollDirection: Axis.horizontal,
                                            controller: executionsController
                                                .scrollControllerOu,
                                            padding: EdgeInsets.zero,
                                            listOfData: executionsController
                                                    .ouModel.value.data ??
                                                [],
                                            itemBuilder:
                                                (context, ou, int index) {
                                              return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 16,
                                                          top: 10,
                                                          bottom: 10),
                                                  child: Obx(
                                                    () => MyRippleEffectWidget(
                                                      onTap: () {
                                                        executionsController
                                                            .selectedIndexOu
                                                            .value = ou.id ?? 0;
                                                        executionsController
                                                            .selectedHashtagIndexDaysOu
                                                            .value = -1;
                                                        executionsController
                                                            .selectedHashtagIndexOu
                                                            .value = -1;
                                                        executionsController
                                                            .selectedQuery
                                                            .value = '';

                                                        serach.text = '';

                                                        executionsController
                                                            .getHashTagApi(
                                                                ou.id ?? 1);
                                                      },
                                                      child: Opacity(
                                                        opacity: executionsController
                                                                    .selectedIndexOu
                                                                    .value ==
                                                                ou.id
                                                            ? 1.0
                                                            : 0.3,
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(4),
                                                          //       decoration: BoxDecoration(
                                                          //           borderRadius:
                                                          //               BorderRadius.circular(8),
                                                          //           // border: executionsController.selectedIndexOu.value ==ou.id
                                                          //           //     ? Border.all(
                                                          //           //         color: AppColors
                                                          //           //             .outlineColor)
                                                          //           //     : null
                                                          // ),
                                                          child: Column(
                                                            children: [
                                                              squareNetworkCacheImgWidget(
                                                                fit: BoxFit
                                                                    .contain,
                                                                imageUrl:
                                                                    ou.image ??
                                                                        '',
                                                                height: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.07,
                                                              ),
                                                              SizedBox(
                                                                height: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.01,
                                                              ),
                                                              AppText(
                                                                  text:
                                                                      ou.acronyms ??
                                                                          '',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize:
                                                                      12.dp,
                                                                  color: ou.colorCode !=
                                                                              null &&
                                                                          ou.colorCode!
                                                                              .isNotEmpty
                                                                      ? Color(int
                                                                          .parse(
                                                                              "0xFF${ou.colorCode!}"))
                                                                      : const Color(
                                                                          0xFF000000) // Default to black
                                                                  )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ));
                                            },
                                          ),
                                        ),
                                        MyRippleEffectWidget(
                                            onTap: () {
                                              executionsController.scrollList();
                                            },
                                            child: arrowRight())
                                      ],
                                    ),
                                  )
                                ],
                              )),
                    Obx(() => executionsController.isHashTagLoading.value
                        ? const SizedBox()
                        : (executionsController.hashtagModel.value.data ?? [])
                                .isEmpty
                            ? const SizedBox()
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      right: 16.0,
                                    ),
                                    child: Row(
                                      // mainAxisAlignment:
                                      //     MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: AppText(
                                            key: _photoFilterKey,
                                            text:  AppString().popularHastags,
                                            fontSize: 14.dp,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.black1TextColor,
                                          ),
                                        ),

                                        SizedBox(
                                          height: 8.dp,
                                        ),
                                        Expanded(
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(left: 5),
                                            child: Container(
                                                height: 1.dp,
                                                color: AppColors
                                                    .outlineColor // Line color
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.005,
                                  ),
                                  SizedBox(
                                    height: 65.dp,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: CustomListView<HashtagList>(
                                            // Using dynamic type as it's a mix of Day and HashtagList
                                            scrollDirection: Axis.horizontal,
                                            padding: EdgeInsets.zero,
                                            controller: executionsController
                                                .scrollControllerHashtag,
                                            listOfData: [
                                              ...?executionsController
                                                  .hashtagModel.value.days,
                                              ...?executionsController
                                                  .hashtagModel.value.data,
                                            ],
                                            // List containing both Day and Hashtag items
                                            itemBuilder:
                                                (context, item, index) {
                                              bool isDay = item.name == null;
                                              // bool isSelected = executionsController
                                              //         .selectedHashtagIndexOu.value ==
                                              //     (isDay ? index : index);

                                              return MyRippleEffectWidget(
                                                onTap: () {
                                                  if (!isDay) {
                                                    executionsController
                                                        .selectedHashtagIndexDaysOu
                                                        .value = index;
                                                    executionsController
                                                        .selectedHashtagIndexOu
                                                        .value = -1;
                                                    serach.text = '';
                                                    executionsController
                                                        .selectedQuery
                                                        .value = '${AppString().days}';
                                                    executionsController.getGalleryApi(
                                                        selectedHashtag:
                                                            item.id ?? 0,
                                                        selectedIndexOfOu:
                                                            executionsController
                                                                .selectedIndexOu
                                                                .value,
                                                        selectedHashtagDays:
                                                            executionsController
                                                                .selectedHashtagIndexDaysOu
                                                                .value,
                                                        page: 1,
                                                        type:
                                                            executionsController
                                                                .selectedQuery
                                                                .value);
                                                  } else {
                                                    // Handle Hashtag selection logic
                                                    executionsController
                                                        .selectedHashtagIndexOu
                                                        .value = item.id;
                                                    executionsController
                                                        .selectedHashtagIndexDaysOu
                                                        .value = -1;
                                                    executionsController
                                                        .selectedQuery
                                                        .value = '${AppString().hashtag}';
                                                    serach.text = '';
                                                    executionsController
                                                        .getGalleryApi(
                                                      selectedHashtag:
                                                          item.id ?? 0,
                                                      selectedIndexOfOu:
                                                          executionsController
                                                              .selectedIndexOu
                                                              .value,
                                                      selectedHashtagDays:
                                                          executionsController
                                                              .selectedHashtagIndexDaysOu
                                                              .value,
                                                      type: executionsController
                                                          .selectedQuery.value,
                                                      page: 1,
                                                    );
                                                  }
                                                  log('${executionsController.selectedHashtagIndexOu.value}');
                                                },
                                                child: !isDay
                                                    ? item.name ==
                                                            '${AppString().live1}' //AppString.live
                                                        ? Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    right: 8,
                                                                    top: 4,
                                                                    bottom: 4),
                                                            child: Obx(
                                                              () => Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(8),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  border: Border.all(
                                                                      color: AppColors
                                                                          .outlineColor),
                                                                ),
                                                                child: Center(
                                                                  child: AppText(
                                                                      text:
                                                                          '${item.name ?? ''}',
                                                                      fontSize: executionsController.selectedHashtagIndexDaysOu.value ==
                                                                              index
                                                                          ? 14
                                                                              .dp
                                                                          : 12
                                                                              .dp,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w700,
                                                                      color: AppColors
                                                                          .primaryColor1),
                                                                ),
                                                              ),
                                                            ))
                                                        : Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    right: 8,
                                                                    top: 4,
                                                                    bottom: 4),
                                                            child: Obx(() =>
                                                                AnimatedDays(
                                                                  name:
                                                                      item.name ??
                                                                          ' ',
                                                                  fontSize: executionsController
                                                                              .selectedHashtagIndexDaysOu
                                                                              .value ==
                                                                          index
                                                                      ? 13.dp
                                                                      : 11.dp,
                                                                ))

                                                            // Container(
                                                            //   padding: const EdgeInsets
                                                            //       .all(8),
                                                            //   decoration: BoxDecoration(
                                                            //
                                                            //    shape: BoxShape.circle,
                                                            //     border: Border.all(
                                                            //         color: AppColors
                                                            //             .outlineColor),
                                                            //   ),
                                                            //   child: Center(
                                                            //     child: AppText(
                                                            //       text:
                                                            //       item.name ?? ' ',
                                                            //       fontSize: 11.dp,
                                                            //       fontWeight:
                                                            //       FontWeight.w600,
                                                            //       color:AppColors.black,
                                                            //     ),
                                                            //   ),
                                                            // ),
                                                            )
                                                    : Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                right: 16,
                                                                top: 10,
                                                                bottom: 10),
                                                        child: Obx(
                                                          () =>
                                                              MyRippleEffectWidget(
                                                            onTap: () {
                                                              executionsController
                                                                  .selectedHashtagIndexOu
                                                                  .value = item.id;
                                                              executionsController
                                                                      .selectedQuery
                                                                      .value =
                                                                  '${AppString().hashtag}';
                                                              executionsController
                                                                  .selectedHashtagIndexDaysOu
                                                                  .value = -1;
                                                              serach.text = '';
                                                              executionsController
                                                                  .getGalleryApi(
                                                                selectedHashtag:
                                                                    item.id ??
                                                                        0,
                                                                selectedIndexOfOu:
                                                                    executionsController
                                                                        .selectedIndexOu
                                                                        .value,
                                                                selectedHashtagDays:
                                                                    executionsController
                                                                        .selectedHashtagIndexDaysOu
                                                                        .value,
                                                                type: executionsController
                                                                    .selectedQuery
                                                                    .value,
                                                                page: 1,
                                                              );
                                                              log('${executionsController.selectedHashtagIndexOu.value}');
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          8),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: executionsController
                                                                            .selectedHashtagIndexOu
                                                                            .value ==
                                                                        item.id
                                                                    ? AppColors
                                                                        .primaryColor1
                                                                    : AppColors
                                                                        .white,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15),
                                                                border: Border.all(
                                                                    color: AppColors
                                                                        .outlineColor),
                                                              ),
                                                              child: Center(
                                                                child: AppText(
                                                                  text:
                                                                      '#${item.title ?? ' '}',
                                                                  fontSize:
                                                                      14.dp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: executionsController
                                                                              .selectedHashtagIndexOu
                                                                              .value ==
                                                                          item
                                                                              .id
                                                                      ? AppColors
                                                                          .white
                                                                      : AppColors
                                                                          .containerShadesColor,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                              );
                                            },
                                          ),
                                        ),
                                        MyRippleEffectWidget(
                                            onTap: () {
                                              executionsController
                                                  .scrollHashtagList();
                                            },
                                            child: arrowRight())
                                      ],
                                    ),
                                  )
                                ],
                              )),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.005,
                    ),
                    Obx(() => executionsController.isGalleryOnceLoading.value
                        ? Container()
                        : (executionsController.galleryModel.value.data?.data ??
                                    [])
                                .isEmpty
                            ?

                    Padding(
                      padding: const EdgeInsets.only(top: 130),
                      child: Center(
                        child: Column(
                          children: [
                            AppText(
                              text: AppString().noExecutionsDoneYetDay,
                              fontWeight: FontWeight.w600,
                              fontSize: 16.dp,
                              textAlign: TextAlign.center,
                            ),
                            AppText(
                              text: AppString().yetForDay,
                              fontWeight: FontWeight.w400,
                              fontSize: 11.dp,
                              textAlign: TextAlign.center,
                              color: AppColors.lightGreyText,
                            ),
                          ],
                        ),
                      ),
                    )
                    // Padding(
                    //           padding: const EdgeInsets.only(top: 56,left: 8,right: 9),
                    //           child: Center(
                    //               child: AppText(
                    //                 text: AppString().noExecutionsDoneYetDay,
                    //                 fontWeight: FontWeight.w400,
                    //                 fontSize: 17.dp,
                    //                 textAlign: TextAlign.center,
                    //                 letterSpacing: 0.5,
                    //               ),
                    //             ),
                    //         )
                            : Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    right: 16.0,
                                  ),
                                  child: CustomGridView<GalleryList>(
                                      listOfData: executionsController
                                              .galleryModel.value.data?.data ??
                                          [],
                                      fetchMore: executionsController
                                          .galleryHasMoreData.value,
                                      loader: const CircularLoader(),

                                      // listOfData: data ?? [],
                                      controller: _scrollController,
                                      itemBuilder: (context, gallery, index) {
                                        int localIndex = -1;
                                        if (index == 1) {
                                          localIndex = index;
                                        }
                                        RxBool isLiked =
                                            (gallery.isLikesByAuthUser == 1)
                                                .obs;
                                        RxInt likesCount =
                                            (gallery.likes ?? 0).obs;
                                        RxInt commentCount =
                                            (gallery.comments ?? 0).obs;
                                        print('commentCount -- -$commentCount');
                                        return Obx(() => Padding(
                                              padding: executionsController
                                                          .galleryModel
                                                          .value
                                                          .data
                                                          ?.data
                                                          ?.length ==
                                                      index + 1
                                                  ? EdgeInsets.only(
                                                      bottom: 20.dp)
                                                  : EdgeInsets.zero,
                                              child: MyRippleEffectWidget(
                                                onTap: () async {
                                                  if (!await CheckInternetConnection()
                                                      .internetAvailable()) {
                                                    AppSnackBar
                                                        .noInterNetSnackBar();
                                                    return;
                                                  }
                                                  Get.to(
                                                    PostDetailScreen(
                                                      isNavigatedFromExecution:
                                                          true,
                                                      postId: gallery.id ?? 0,
                                                      gallery: gallery,
                                                      postType: 2,
                                                    ),
                                                  );
                                                },
                                                child: Column(
                                                  children: [
                                                    // Add static image above the second image
                                                    if (localIndex == 1)
                                                      MyRippleEffectWidget(
                                                        onTap: () {
                                                          return;
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                            bottom: 5,
                                                            right: 5,
                                                          ),
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        15),
                                                            child: Image.asset(
                                                              IconsAsset
                                                                  .executionStatic,
                                                              // Replace with your static image asset
                                                              height: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.15,
                                                              width:
                                                                  MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width,
                                                              // Adjust the height as needed
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    Stack(
                                                      children: [
                                                        // Background image

                                                        squareNetworkCacheImgWidget(
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.28,
                                                          width: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .width,
                                                          imageUrl: gallery
                                                                      .media
                                                                      ?.isNotEmpty ==
                                                                  true
                                                              ? gallery
                                                                  .media![0]
                                                              : '',
                                                          radius: 8,
                                                        ),
                                                        // Comment icon
                                                        Positioned(
                                                          bottom: 5,
                                                          right: 5,
                                                          child: Column(
                                                            children: [
                                                              MyRippleEffectWidget(
                                                                onTap:
                                                                    () async {
                                                                  if (!await CheckInternetConnection()
                                                                      .internetAvailable()) {
                                                                    AppSnackBar
                                                                        .noInterNetSnackBar();
                                                                    return;
                                                                  }
                                                                  homeController
                                                                      .sharePostController(
                                                                          postId:
                                                                              gallery.id ?? 0);
                                                                  downloadAndShareImage(
                                                                      gallery.media?[
                                                                              0] ??
                                                                          '',
                                                                      gallery.caption ??
                                                                          '',
                                                                      '',
                                                                  gallery.id??0,true,"post"
                                                                  );
                                                                },
                                                                child: Container(
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            13),
                                                                    decoration: BoxDecoration(
                                                                        shape: BoxShape
                                                                            .circle,
                                                                        color: AppColors
                                                                            .white),
                                                                    child: SvgPicture.asset(
                                                                        IconsAsset
                                                                            .share1)),
                                                              ),
                                                              SizedBox(
                                                                  height:
                                                                      11.dp),
                                                              MyRippleEffectWidget(
                                                                onTap: () {
                                                                  // homeController
                                                                  //     .getCommentController(
                                                                  //         page: 1,
                                                                  //         postId: gallery
                                                                  //                 .id ??
                                                                  //             0);
                                                                  // _buildBottomCommentSheet(
                                                                  //     gallery.id ?? 0,
                                                                  //     gallery);
                                                                },
                                                                child: Column(
                                                                  children: [
                                                                    Container(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            6),
                                                                        decoration: BoxDecoration(
                                                                            shape: BoxShape
                                                                                .circle,
                                                                            color: AppColors
                                                                                .white),
                                                                        child: SvgPicture
                                                                            .asset(
                                                                          IconsAsset
                                                                              .comment1,
                                                                          height:
                                                                              24.dp,
                                                                          width:
                                                                              24.dp,
                                                                        )),
                                                                    SizedBox(
                                                                        height:
                                                                            2.dp),
                                                                    Obx(() =>
                                                                        AppText(
                                                                          text:
                                                                              NumberFormatter().formatNumber(commentCount.value),
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                          fontSize:
                                                                              12.dp,
                                                                          color:
                                                                              AppColors.white,
                                                                        )),
                                                                  ],
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  height: 2.dp),
                                                              Obx(
                                                                () =>
                                                                    MyRippleEffectWidget(
                                                                  onTap:
                                                                      () async {
                                                                    if (!await CheckInternetConnection()
                                                                        .internetAvailable()) {
                                                                      AppSnackBar
                                                                          .noInterNetSnackBar();
                                                                      return;
                                                                    }
                                                                    if (isLiked
                                                                        .value) {
                                                                      isLiked.value =
                                                                          false; // Dislike
                                                                      likesCount
                                                                          .value--;
                                                                      gallery.likes =
                                                                          (gallery.likes! -
                                                                              1);
                                                                      gallery.isLikesByAuthUser =
                                                                          0;
                                                                      homeController.disLikePostController(
                                                                          postId:
                                                                              gallery.id ?? 0);
                                                                    } else {
                                                                      isLiked.value =
                                                                          true; // Like
                                                                      likesCount
                                                                          .value++;
                                                                      gallery.isLikesByAuthUser =
                                                                          1;
                                                                      gallery.likes =
                                                                          (gallery.likes! +
                                                                              1);
                                                                      homeController.likePostController(
                                                                          postId:
                                                                              gallery.id ?? 0);
                                                                    }
                                                                  },
                                                                  child: Container(
                                                                      padding: const EdgeInsets.all(11),
                                                                      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white),
                                                                      child: SvgPicture.asset(
                                                                        isLiked.value
                                                                            ? IconsAsset.favorite // Show liked icon
                                                                            : IconsAsset.favoriteIcon,
                                                                        height:
                                                                            16.dp,
                                                                        width: 16
                                                                            .dp,
                                                                      )),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  height: 2.dp),
                                                              Obx(
                                                                () =>
                                                                    MyRippleEffectWidget(
                                                                  onTap: () {
                                                                    // homeController
                                                                    //     .getPostLikeListController(
                                                                    //         page: 1,
                                                                    //         postId: gallery
                                                                    //                 .id ??
                                                                    //             0);
                                                                    //
                                                                    // _buildBottomLikeSheet(
                                                                    //     gallery.id ?? 0);
                                                                  },
                                                                  child:
                                                                      AppText(
                                                                    text: NumberFormatter()
                                                                        .formatNumber(
                                                                            likesCount.value),
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    fontSize:
                                                                        12.dp,
                                                                    color: AppColors
                                                                        .white,
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  height: 6.dp),
                                                            ],
                                                          ),
                                                        ),
                                                        // Text container on the left
                                                        Positioned(
                                                          bottom: 5,
                                                          left: 5,
                                                          child: Row(
                                                            children: [
                                                              // Profile image
                                                              roundNetworkCacheImgWidget(
                                                                imageUrl: gallery
                                                                        .postUserProfileImage ??
                                                                    '',
                                                                height: 22.dp,
                                                                width: 22.dp,
                                                              ),
                                                              // Text details
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            5),
                                                                child: AppText(
                                                                  text: gallery
                                                                          .postUserName ??
                                                                      '',
                                                                  fontSize:
                                                                      11.dp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  color:
                                                                      AppColors
                                                                          .white,
                                                                  maxLines: 1,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ));
                                      }),
                                ),
                              )),
                  ],
                ),
              ),
            ),
            if (executionsController.isGalleryOnceLoading.value)
              Container(
                  color: AppColors.redLightShadeColor.withOpacity(0.6),
                  child: CircularLoader())
          ],
        ),
      ),
    );
  }

  Container arrowRight() {
    return Container(
        margin: const EdgeInsets.only(right: 6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.white,
          boxShadow: const [
            BoxShadow(
              color: AppColors.grey1TextColor,
              blurRadius: 2.0,
              offset: Offset(0, 2),
              spreadRadius: 0,
            ),
          ],
        ),
        child: IconWidget(
          image: IconsAsset.rightArrow,
          height: 11.dp,
          padding: EdgeInsets.all(4),
        ));
  }

  _buildBottomCommentSheet(int postId, GalleryList post) {
    return Get.bottomSheet(
      CommentWidget(
        gallery: post,
        postId: postId,
        postType: 2,
      ),
      isScrollControlled: true,
    );
  }

  _buildBottomLikeSheet(int postId) {
    return Get.bottomSheet(
      PostLikeWidget(
        postId: postId,
      ),
      isScrollControlled: true,
    );
  }
}

class AnimatedDays extends StatefulWidget {
  final String name;
  final double fontSize;

  const AnimatedDays({super.key, required this.name, required this.fontSize});

  @override
  State<AnimatedDays> createState() => _AnimatedDaysState();
}

class _AnimatedDaysState extends State<AnimatedDays>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Center(
          child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: LineBorderPainterV2(
                    rotationAngle: _controller.value * 2 * 3.14159,
                  ),
                  child: child,
                );
              },
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.outlineColor),
                ),
                child: Center(
                  child: AppText(
                      text: widget.name,
                      fontSize: widget.fontSize,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor1),
                ),
              ))),
    );
  }
}

class ExecutionTutorialHelper {
  static TutorialCoachMark? _activeTutorial;

  static void dispose() {
    _activeTutorial?.finish();
    _activeTutorial = null;
  }

  static void showTutorial(BuildContext context, List<TargetFocus> targets) {
    _activeTutorial = TutorialCoachMark(
      targets: targets,
      pulseEnable: false,
      hideSkip: true,
      colorShadow: Colors.black54,
      paddingFocus: 10,
      opacityShadow: 0.8,
      onFinish: () {
        AppSharedPreference.setExecutionTutorialDone(true);

        if (kDebugMode) {
          print("Tutorial finished");
        }
        _activeTutorial = null;
      },
      onClickTarget: (target) {
        if (kDebugMode) {
          print('${target.identify} clicked');
        }
      },
      onSkip: () {
        AppSharedPreference.setExecutionTutorialDone(true);

        if (kDebugMode) {
          print("Tutorial skipped");
        }
        _activeTutorial = null;

        return true;
      },
    )..show(context: context);
  }

  static List<TargetFocus> createTargets({
    required GlobalKey photoFilterKey,
  }) {
    return [
      TargetFocus(
        identify: "photoFilter",
        keyTarget: photoFilterKey,
        alignSkip: Alignment.topCenter,
        radius: 8,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, controller) {
              return Padding(
                padding: EdgeInsets.only(top: 1.dp),
                child: _buildStandardTooltip(
                    stepNumber: '',
                    title: AppString().photoFilter,
                    description: AppString().filterImages,
                    controller: controller,
                    context: context),
              );
            },
          ),
        ],
      ),
    ];
  }

  static Widget _buildStandardTooltip({
    required String stepNumber,
    required String title,
    required String description,
    required TutorialCoachMarkController controller,
    bool isLast = false,
    required BuildContext context,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(12.dp),
      margin: EdgeInsets.all(8.dp),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          stepNumber.isEmpty
              ? const SizedBox()
              : AppText(
                  text: stepNumber,
                  color: AppColors.blackTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
          SizedBox(height: stepNumber.isEmpty ? 0 : 8),
          AppText(
            text: title,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            fontFamily: 'Source Sans Pro',
          ),
          const SizedBox(height: 8),
          AppText(
            text: description,
            color: AppColors.unselectedTextColor,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: 'Source Sans Pro',
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Spacer(),
              // TextButton(
              //   onPressed: () {
              //     controller.skip();
              //   },
              //   child: AppText(
              //     text: AppString().skip,
              //     color: AppColors.blackTextColor,
              //     fontSize: 18,
              //     fontWeight: FontWeight.w600,
              //   ),
              // ),
              // SizedBox(
              //   width: MediaQuery.sizeOf(context).width / 10,
              // ),
              ElevatedButton(
                onPressed: () {
                  if (isLast) {
                    controller.next();
                  } else {
                    controller.next();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: AppText(
                    text: isLast ? AppString().finish : AppString().continueText,
                    color: AppColors.white,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
