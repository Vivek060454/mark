import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/connect_hub_type_model.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/ripple_effect_widget.dart';
import '../home/widget/menu_option_widget.dart';
import 'connecthub_list_widget.dart';
import 'controller/connect_hub_controller.dart';

class ConnectHubScreen extends StatefulWidget {
  const ConnectHubScreen({super.key});

  @override
  State<ConnectHubScreen> createState() => _ConnectHubScreenState();
}

class _ConnectHubScreenState extends State<ConnectHubScreen> with SingleTickerProviderStateMixin {
  final GlobalKey appBarKey = GlobalKey();
  TextEditingController serach = TextEditingController();

  final ConnectHubController connectHubController = Get.put(ConnectHubController());
  Timer? _debounce;
  final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await connectHubController.geConnectHubTypeApi();
  }

  Future<void> _startListening() async {
    bool available = await _speechToText.initialize(
      onStatus: (status) => log('Speech status: $status'),
      onError: (error) => log('Speech error: $error'),
    );

    if (available) {
      setState(() {
        _isListening = true;
      });

      _showListeningDialog(AppString().listening, AppString().yourMicrophoneIsNowActive);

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
    } else {
      _showListeningDialog(
          AppString().microphoneDisabled, AppString().unableToStartSpeechRecognitionPleaseCheckYourDevice);
    }
  }

  void _stopListening() {
    setState(() {
      _isListening = false;
    });
    _speechToText.stop();

    _showListeningDialog(AppString().speechStopped, AppString().theMicrophoneIsNowTurnedOff);

    Future.delayed(const Duration(seconds: 2), () {
      _closeListeningDialog();
    });
  }

  void _performSearch(String query) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      await connectHubController.geConnectHubApi(
          type: connectHubController.selectedIndexType.value, query: query, page: 1);
    });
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
            color: _isListening ? Colors.green[200] : Colors.red[200], // Green if listening, Red if not
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isListening ? Icons.mic : Icons.mic_off,
                  size: 50,
                  color: _isListening ? Colors.green[900] : Colors.red[900],
                ),
                const SizedBox(height: 10),
                Text(
                  title,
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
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
              hintText: AppString().search,

              // hintText: "Search for “your city",
              fillColor: AppColors.lightShadeGreyColor,
              filled: true,
              prefixIcon: MyRippleEffectWidget(
                onTap: _isListening ? _stopListening : _startListening,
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
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              height: 8.dp,
            ),
            Obx(
              () => connectHubController.isConnectHubTypeLoading.value
                  ? const SizedBox()
                  : (connectHubController.connectHubTypeModel.value.data ?? []).isEmpty
                      ? const SizedBox()
                      : Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          height: 50.dp,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.outlineColor),
                            borderRadius: BorderRadius.circular(90),
                          ),
                          child: CustomListView<ConnectTypeList>(
                            scrollDirection: Axis.horizontal,
                            listOfData: connectHubController.connectHubTypeModel.value.data ?? [],
                            itemBuilder: (context, type, index) {
                              return MyRippleEffectWidget(
                                onTap: () async {
                                  serach.text = '';

                                  await connectHubController.geConnectHubApi(page: 1, type: type.id);
                                  connectHubController.selectedIndexType.value = type.id ?? 0;
                                },
                                child: Obx(
                                  () => Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(48),
                                        color: connectHubController.selectedIndexType.value == type.id
                                            ? AppColors.primaryColor1
                                            : AppColors.white),
                                    child: Center(
                                      child: AppText(
                                        text: type.title ?? '',
                                        fontSize: 14.dp,
                                        fontWeight: FontWeight.w500,
                                        color: connectHubController.selectedIndexType.value == type.id
                                            ? AppColors.white
                                            : AppColors.primaryColor1,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 56),
                child: ConnectHubListWidget(
                  type: connectHubController.selectedIndexType.value,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
