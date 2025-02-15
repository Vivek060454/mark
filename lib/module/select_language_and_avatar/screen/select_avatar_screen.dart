import 'dart:math';

import 'package:crisp_chat/crisp_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/module/select_language_and_avatar/controller/select_language_and_avatar_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_button.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../executions/screen/animate_circle.dart';

class SelectAvatarScreen extends StatefulWidget {
  const SelectAvatarScreen({super.key});

  @override
  State<SelectAvatarScreen> createState() => _SelectAvatarScreenState();
}

class _SelectAvatarScreenState extends State<SelectAvatarScreen> {
  final SelectLanguageAndAvatarController _avatarController = Get.find();
  String? argument;
  late CrispConfig config;
  final String websiteID = '29914cdb-969d-428f-8bfe-d9a849ab40f5';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    config = CrispConfig(
      websiteID: websiteID,
      user: User(
          // email: AppSharedPreference.getEmail,
          // nickName: AppSharedPreference.getUserName,
          ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());
    argument = Get.arguments;
  }

  apiCall() async {
    await _avatarController.selectAvatarApi();
  }

  void _showImageSourceOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(
                Icons.photo_library,
                color: AppColors.redGradient1,
              ),
              title: AppText(text: AppString().gallery),
              onTap: () {
                Navigator.pop(context);
                _avatarController.pickProfileImage(ImageSource.gallery,
                    callApi: false);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.camera_alt,
                color: AppColors.redGradient1,
              ),
              title: AppText(text: AppString().camera),
              onTap: () {
                Navigator.pop(context);
                _avatarController.pickProfileImage(ImageSource.camera,
                    callApi: false);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.cancel),
              title: AppText(text: AppString().cancel),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(
        () => SafeArea(
          child: _avatarController.isLoading.value
              ? loadingWidget()
              : Stack(
                  children: [
                    SvgPicture.asset(LineAsset.avatar,width: MediaQuery.of(context).size.width,fit: BoxFit.contain,),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height:  MediaQuery.of(context).size.height * 0.02),

                          if ((argument ?? '') == 'profile')
                            GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Icon(
                                  Icons.arrow_back,
                                  // size: 40.dp,
                                )),
                          SizedBox(height:  MediaQuery.of(context).size.height * 0.05),
                          // AppText(
                          //   text: AppString().selectYourFavoriteAvatar,
                          //   fontSize: 17.dp,
                          //   fontWeight: FontWeight.w400,
                          //   fontFamily: AppString.tcccFontFamilyName,
                          //   color: AppColors.blackTabHeading,
                          // ),
                          SizedBox(height:  MediaQuery.of(context).size.height * 0.12),
                          // AnimatedAvatar(),
                          Center(
                            child: const AnimatedAvatar(),
                          ),
                          SizedBox(height:  MediaQuery.of(context).size.height * 0.02),
                          Align(
                            alignment: Alignment.center,
                            child: MyRippleEffectWidget(
                              onTap: () {
                                _showImageSourceOptions();
                              },
                              child: AppText(
                                text: AppString().chooseFromLibrary,
                                fontSize: 14.dp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.redGradient1,
                              ),
                            ),
                          ),
                          SizedBox(height: 14.h),

                          ///
                          Expanded(
                            child: SingleChildScrollView(
                              child: Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 20.dp),
                                child: GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 20.dp,
                                    mainAxisSpacing: 8.dp,
                                  ),
                                  itemCount: _avatarController
                                          .avatarModel.value.data?.length ??
                                      0,
                                  itemBuilder: (context, index) => Container(

                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 3,
                                        color: _avatarController
                                                    .selectedId.value ==
                                                _avatarController.avatarModel
                                                    .value.data?[index].id
                                            ? AppColors.redGradient1
                                            : AppColors.transparent,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: MyRippleEffectWidget(

                                      borderRadius: 10000000000,
                                      splashColor: AppColors.black,
                                      onTap: () {
                                        _avatarController.imagePath.value = '';
                                        _avatarController.selectedId.value =
                                            _avatarController.avatarModel.value
                                                    .data?[index].id ??
                                                0;
                                        _avatarController
                                            .selectedAvatarIndex.value = index;
                                      },
                                      child: roundNetworkCacheImgWidget(
                                        borderRadius: 10000000000,
                                        height: 70,
                                        width: 70,
                                        imageUrl: _avatarController.avatarModel
                                                .value.data?[index].image ??
                                            '',

                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              if ((argument ?? '') != 'profile')
                                MyRippleEffectWidget(
                                  onTap: () async {
                                    await FlutterCrispChat.openCrispChat(
                                        config: config);
                                  },
                                  borderRadius: 100,
                                  child: Image.asset(
                                    IconsAsset.chatIcon,
                                    scale: 5,
                                  ),
                                ),
                              Expanded(
                                child: CustomButtonWithNextIcon(
                                  onTap: _avatarController
                                              .isUploadLoading.value ||
                                          (_avatarController
                                                  .imagePath.value.isEmpty &&
                                              _avatarController
                                                      .selectedAvatarIndex
                                                      .value ==
                                                  -1 &&
                                              _avatarController
                                                      .selectedId.value ==
                                                  -1)
                                      ? () {}
                                      : () async {
                                          if (_avatarController
                                                      .selectedId.value ==
                                                  -1 &&
                                              _avatarController
                                                  .imagePath.value.isEmpty) {
                                            AppSnackBar.showSnackBar(
                                                message: AppString()
                                                    .pleaseSelectAvatar,
                                                title: AppString().errorWord);
                                          } else {
                                            if (_avatarController
                                                .imagePath.value.isNotEmpty) {
                                              await _avatarController
                                                  .setUserProfileController(
                                                imagePath: _avatarController
                                                    .imagePath.value,
                                                fromWhere: ((argument ?? '') ==
                                                        'profile')
                                                    ? 'profile'
                                                    : 'on-board',
                                              );
                                            } else {
                                              await _avatarController
                                                  .setUserAvatarController(
                                                avatarId: _avatarController
                                                    .selectedId.value
                                                    .toString(),
                                                fromWhere: ((argument ?? '') ==
                                                        'profile')
                                                    ? 'profile'
                                                    : 'on-board',
                                              );
                                            }
                                          }
                                        },
                                  text: _avatarController.isUploadLoading.value
                                      ? AppString().loading
                                      : ((argument ?? '') == 'profile')
                                          ? AppString().saveChanges
                                          : AppString().saveAndContinue,
                                  height: 42.dp,
                                  color: _avatarController
                                              .imagePath.value.isEmpty &&
                                          _avatarController
                                                  .selectedAvatarIndex.value ==
                                              -1 &&
                                          _avatarController.selectedId.value ==
                                              -1
                                      ? AppColors.disableButton
                                      : AppColors.redGradient1,
                                  textColor: _avatarController
                                              .imagePath.value.isEmpty &&
                                          _avatarController
                                                  .selectedAvatarIndex.value ==
                                              -1 &&
                                          _avatarController.selectedId.value ==
                                              -1
                                      ? AppColors.disableText
                                      : AppColors.white,
                                ),
                              ),
                            ],
                          ),
                          if ((argument ?? '') == 'profile')
                            const SizedBox(height: 10),
                        ],
                      ),
                    ),

                  ],
                ),
        ),
      ),
    );
  }
}
class AnimatedAvatar extends StatefulWidget {


  const AnimatedAvatar({super.key,});

  @override
  State<AnimatedAvatar> createState() => _AnimatedAvatarState();
}

class _AnimatedAvatarState extends State<AnimatedAvatar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final SelectLanguageAndAvatarController _avatarController = Get.find();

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
    return  AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: LineBorderPainterV3(
              rotationAngle: _controller.value * 2 * 3.14159,
            ),
            child: child,
          );
        },
        child:  Obx(()=> Padding(
          padding: const EdgeInsets.all(4.0),
          child: _avatarController
              .imagePath.value.isNotEmpty
              ? squareFileImage(
            imageUrl:
            _avatarController.imagePath.value,
            height: MediaQuery.of(context).size.height * 0.15,
            width: MediaQuery.of(context).size.height * 0.15,
            borderRadius: BorderRadius.circular(100),
          )
              : roundNetworkCacheImgWidget(
            height: MediaQuery.of(context).size.height * 0.15,
            width: MediaQuery.of(context).size.height * 0.15,
            imageUrl: _avatarController
                .avatarModel
                .value
                .data?[_avatarController
                .selectedAvatarIndex.value]
                .image ??
                '',
          ),
        ),)
    );
  }
}



class LineBorderPainterV3 extends CustomPainter {
  final double rotationAngle;

  LineBorderPainterV3({required this.rotationAngle});

  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      AppColors.redGradient1,
      AppColors.orangeGradient2,
      AppColors.lightBlueGradient4
    ];
    const double lineLength = 4;
    const double spacing = 3;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - lineLength / 2;

    final totalCircumference = 2 * 3.14159 * radius;
    final numLines = (totalCircumference / (lineLength + spacing)).floor();

    for (int i = 0; i < numLines; i++) {
      final startTheta = (i / numLines) * 2 * 3.14159 + rotationAngle;
      final endTheta = startTheta + (lineLength / radius);

      final startX = center.dx + radius * cos(startTheta);
      final startY = center.dy + radius * sin(startTheta);
      final endX = center.dx + radius * cos(endTheta);
      final endY = center.dy + radius * sin(endTheta);
      final gradient = LinearGradient(
        colors: [
          AppColors.redGradient1,
          AppColors.orangeGradient2,
          AppColors.lightBlueGradient4
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        Paint()
          ..shader = gradient
        // ..color = colors[i % colors.length]
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant LineBorderPainterV3 oldDelegate) {
    return oldDelegate.rotationAngle != rotationAngle;
  }
}