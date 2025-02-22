import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/connect_hub_type_model.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../../helper/shared_preference.dart';
import '../../utils/app_colors.dart';
import '../../widgets/ripple_effect_widget.dart';
import '../home/widget/menu_option_widget.dart';
import 'connecthub_list_widget.dart';
import 'controller/connect_hub_controller.dart';

class ConnectHubScreen extends StatefulWidget {
  const ConnectHubScreen({super.key});

  @override
  State<ConnectHubScreen> createState() => _ConnectHubScreenState();
}

class _ConnectHubScreenState extends State<ConnectHubScreen> {
  final GlobalKey appBarKey = GlobalKey();
  TextEditingController serach = TextEditingController();

  final ConnectHubController connectHubController =
      Get.put(ConnectHubController());
  late TutorialCoachMark tutorialCoachMark;
  final GlobalKey _resourcesKey = GlobalKey();
  final GlobalKey _insideScoopKey = GlobalKey();
  bool isNewUser = AppSharedPreference.getConnectHubTutorialDone ?? false;

// Define keys for each type title dynamically
  List<GlobalKey> typeKeys = [];

  @override
  void initState() {
    super.initState();
    _initializeData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {});
      }
      if (!isNewUser) {
        Future.delayed(
            const Duration(milliseconds: 300), showConnectHubTutorial);
      }
    });
  }

  Future<void> _initializeData() async {
    connectHubController.isConnectOnceLoading.value = true;
    await connectHubController.geConnectHubTypeApi();
  }

  void showConnectHubTutorial() {
    debugPrint("Showing tutorial");
    final targets = ConnectHubTutorialHelper.createTargets(
      resourcesKey: _resourcesKey,
      insideScoopKey: _insideScoopKey,
    );

    ConnectHubTutorialHelper.showTutorial(context, targets);
  }

  @override
  void dispose() {
    ConnectHubTutorialHelper.dispose(); // Dispose tutorial when leaving screen

    super.dispose();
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
            leadingWidth: MediaQuery.of(context).size.width * 0.5,
            leading: Padding(
              padding: const EdgeInsets.only(top: 16, left: 21),
              child: AppText(
                text: AppString().explore,
                fontSize: 22.dp,
                fontWeight: FontWeight.w600,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                fontFamily: AppString.tcccFontFamilyName,
              ),
            )),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            Obx(
              () => connectHubController.isConnectHubTypeLoading.value
                  ? const SizedBox()
                  : (connectHubController.connectHubTypeModel.value.data ?? [])
                          .isEmpty
                      ? const SizedBox()
                      : Container(
                          // key: _resourcesKey,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          height: 50.dp,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.outlineColor),
                            borderRadius: BorderRadius.circular(90),
                          ),
                          child: CustomListView<ConnectTypeList>(
                            scrollDirection: Axis.horizontal,
                            listOfData: connectHubController
                                    .connectHubTypeModel.value.data ??
                                [],
                            itemBuilder: (context, type, index) {
                              // Assign a unique key to each type.title
                              if (typeKeys.length <= index) {
                                typeKeys.add(_resourcesKey);
                                typeKeys.add(_insideScoopKey);
                              }
                              return MyRippleEffectWidget(
                                onTap: () async {
                                  serach.text = '';

                                  await connectHubController.geConnectHubApi(
                                      page: 1, type: type.id);
                                  connectHubController.selectedIndexType.value =
                                      type.id ?? 0;
                                },
                                child: Obx(
                                  () => Container(
                                    key: typeKeys[index],
                                    // Assign GlobalKey here

                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 2, vertical: 2),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 11, vertical: 4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(48),
                                        color: connectHubController
                                                    .selectedIndexType.value ==
                                                type.id
                                            ? AppColors.primaryColor1
                                            : AppColors.white),
                                    child: Center(
                                      child: AppText(
                                        text: type.title ?? '',
                                        fontSize: 14.dp,
                                        fontWeight: connectHubController
                                                    .selectedIndexType.value ==
                                                type.id
                                            ? FontWeight.w500
                                            : FontWeight.w400,
                                        color: connectHubController
                                                    .selectedIndexType.value ==
                                                type.id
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
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: ConnectHubListWidget(
                  type: connectHubController.selectedIndexType.value,
                ),
              ),
            ),
            // SizedBox(
            //   height: 56.dp,
            // )
          ],
        ),
      ),
    );
  }
}

class ConnectHubTutorialHelper {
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
        AppSharedPreference.setConnectHubTutorialDone(true);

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
        AppSharedPreference.setConnectHubTutorialDone(true);

        if (kDebugMode) {
          print("Tutorial skipped");
        }
        _activeTutorial = null;

        return true;
      },
    )..show(context: context);
  }

  static List<TargetFocus> createTargets({
    required GlobalKey resourcesKey,
    required GlobalKey insideScoopKey,
  }) {
    return [
      TargetFocus(
        identify: "resources",
        keyTarget: resourcesKey,
        alignSkip: Alignment.bottomRight,
        radius: 8,
        shape: ShapeLightFocus.RRect,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) {
              return Padding(
                padding: EdgeInsets.only(top: 1.dp),
                child: _buildStandardTooltip(
                    stepNumber: AppString().oneByTwo,
                    title: AppString().exploreResources,
                    description: AppString().accessTraining,
                    controller: controller,
                    context: context),
              );
            },
          ),
        ],
      ),
      TargetFocus(
        identify: "inside",
        keyTarget: insideScoopKey,
        alignSkip: Alignment.bottomRight,
        shape: ShapeLightFocus.RRect,
        // paddingFocus: 90,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            builder: (context, controller) {
              return Padding(
                padding: EdgeInsets.only(top: 10.dp),
                child: _buildStandardTooltip(
                    stepNumber: AppString().twoByTwo,
                    title: AppString().markUpdates,
                    description: AppString().stayInformed,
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
              TextButton(
                onPressed: () {
                  controller.skip();
                },
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: Center(
                    child: AppText(
                      text: AppString().skip,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      color: AppColors.blackTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width / 10,
              ),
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
                child:  SizedBox(
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: Center(
                    child: AppText(
                      text: isLast ? AppString().finish : AppString().next,
                      color: AppColors.white,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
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
