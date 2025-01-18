import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/executions/controller/executions_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';
import 'package:mark_app/widgets/tag_line_loader.dart';

import '../../../helper/shared_preference.dart';
import '../../../model/hashtag_model.dart';
import '../../../model/ou_model.dart';
import '../../../utils/assets.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/icon_widget.dart';
import '../../home/widget/home_summary_detail_widget.dart';
import '../../home/widget/menu_option_widget.dart';

class ExecutionsScreen extends StatefulWidget {
  const ExecutionsScreen({super.key});

  @override
  State<ExecutionsScreen> createState() => _ExecutionsScreenState();
}

class _ExecutionsScreenState extends State<ExecutionsScreen> {
  final ExecutionsController executionsController = Get.find();
  final GlobalKey appBarKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  Timer? _debounce;


  @override
  void initState() {
    super.initState();
    apiCall();
  }

  apiCall() async {
    await executionsController.getGalleryApi(
        loading: executionsController.isGalleryApiCalled.value == 0,
      selectedIndexOfOu: 1,
      selectedHashtag: 1,);
    await executionsController.getOuApi();

  }

  void _toggleMenu() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    } else {
      _showOverlayMenu();
    }
  }

  void _showOverlayMenu() {
    if (appBarKey.currentContext == null) {
      debugPrint("AppBar key context is null. Cannot show overlay menu.");
      return;
    }

    RenderBox renderBox =
        appBarKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
            top: position.dy + 50, right: 15, child: MenuOption());
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }
  @override
  void dispose() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        key: appBarKey,
        elevation: 0,
        actions: [
          MyRippleEffectWidget(
            onTap: _toggleMenu,
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(130.dp),
                  child: Image.file(
                    File(AppSharedPreference.getOfflineProfileImage ?? ''),
                    height: 32.dp,
                    width: 32.dp,
                    errorBuilder: (context, error, stackTrace) =>
                        roundNetworkCacheImgWidget(
                          imageUrl: AppSharedPreference.getOnlineProfileImage ?? '',
                          height: 32.dp,
                          width: 32.dp,
                        ),
                  ),
                ),
              ),
            ),
          ),
        ],
        backgroundColor: AppColors.white,
        leadingWidth: MediaQuery.of(context).size.width * 0.15,
        title: Container(
            height: 45.dp,
            child: TextField(
              controller: executionsController.serach,
              onChanged: (val){
                if (_debounce?.isActive ?? false) _debounce?.cancel();
                _debounce = Timer(const Duration(milliseconds: 300), () async {
                  await executionsController.getGalleryApi(
                    query: val
                   );
                });
              },
              decoration: InputDecoration(
                hintText: "Search for “your city",
                fillColor: AppColors.lightShadeGreyColor,
                filled: true,

                prefixIcon: IconWidget(
                  image: IconsAsset.mic,
                  padding: EdgeInsets.all(13),
                ),
                contentPadding: EdgeInsets.only(top: 2),
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(6.0),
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
      body: Obx(
        () => SafeArea(
          child:Padding(
                      padding: EdgeInsets.only(
                        left: 16.0,
                        right: 16,
                        top: 8,
                        bottom: 70.dp,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(()=>
                          executionsController.isOuLoading.value
                              ? SizedBox()
                              : (executionsController.ouModel.value.data ?? []).isEmpty
                              ? SizedBox()
                              :

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                           children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.center,
                               children: [
                                 AppText(
                                   text: 'OUs',
                                   fontSize: 14.dp,
                                   fontWeight: FontWeight.w600,
                                   color: AppColors.black1TextColor,
                                 ),
                                 SizedBox(
                                   height: 8.dp,
                                 ),
                                 Expanded(
                                   child: Padding(
                                     padding: const EdgeInsets.only(left: 5),
                                     child: Container(
                                         height: 1.dp,
                                         color:
                                         AppColors.outlineColor // Line color
                                     ),
                                   ),
                                 ),
                               ],
                             ),
                            SizedBox(
                               height: 100.dp,
                               child: CustomListView<OuList>(
                                 scrollDirection: Axis.horizontal,
                                 padding: EdgeInsets.zero,
                                 listOfData:executionsController.ouModel.value.data ?? [],
                                 itemBuilder: (context, ou, int index) {
                                   return Padding(
                                     padding: const EdgeInsets.only(
                                         right: 16, top: 10, bottom: 10),
                                     child: MyRippleEffectWidget(
                                       onTap: (){
                                         executionsController.selectedIndexOu.value=ou.id??0;
                                         executionsController.getHashTagApi(ou.id??1);
                                       },
                                       child: Container(
                                         padding: EdgeInsets.all(4),
                                         decoration: BoxDecoration(
                                           borderRadius: BorderRadius.circular(8),
                                           border:executionsController.selectedIndexOu.value==ou.id? Border.all(color: AppColors.outlineColor):null
                                         ),
                                         child: Column(
                                           children: [
                                             squareNetworkCacheImgWidget(
                                               fit: BoxFit.contain,

                                                 imageUrl: ou.image??'', height: 50.dp),
                                             SizedBox(
                                               height: 4.dp,
                                             ),
                                             AppText(
                                               text:ou.acronyms??'',
                                               fontWeight: FontWeight.w600,
                                               fontSize: 12.dp,
                                                 color : ou.colorCode != null && ou.colorCode!.isNotEmpty
                                                     ? Color(int.parse("0xFF${ou.colorCode!}"))
                                                     : Color(0xFF000000)// Default to black
                                             )
                                           ],
                                         ),
                                       ),
                                     ),
                                   );
                                 },
                               ),
                             )

                           ],
                         )),
                          Obx(()=>


                          executionsController.isHashTagLoading.value
                              ? SizedBox()
                              : (executionsController.hashtagModel.value.data ?? []).isEmpty
                              ? SizedBox()
                              :    Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppText(
                                    text: 'Popular hastags',
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.black1TextColor,
                                  ),
                                  SizedBox(
                                    height: 8.dp,
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 5),
                                      child: Container(
                                          height: 1.dp,
                                          color:
                                          AppColors.outlineColor // Line color
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 55.dp,
                                child: CustomListView<HashtagList>(
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.zero,
                                  listOfData:executionsController.hashtagModel.value.data ?? [],
                                  itemBuilder: (context, hashtag,  index) {
                                    return Padding(
                                        padding: const EdgeInsets.only(
                                            right: 16, top: 10, bottom: 10),
                                        child: MyRippleEffectWidget(
                                          onTap: (){
                                            executionsController.selectedHashtagIndexOu.value=hashtag.id??0;
                                            executionsController.getGalleryApi(selectedHashtag:hashtag.id??1 );

                                          },
                                          child: Container(
                                            padding:
                                            EdgeInsets.symmetric(horizontal: 8),
                                            decoration: BoxDecoration(
                                                color:executionsController.selectedHashtagIndexOu.value==hashtag.id? AppColors.primaryColor1:AppColors.white,
                                                borderRadius:
                                                BorderRadius.circular(15),
                                            border: Border.all(color: AppColors.outlineColor)
                                            ),
                                            child: Center(
                                                child: AppText(
                                                  text:'#${hashtag.title??' '}',
                                                  fontSize: 14.dp,
                                                  fontWeight: FontWeight.w600,
                                                  color: executionsController.selectedHashtagIndexOu.value==hashtag.id? AppColors.white:AppColors.containerShadesColor,
                                                )),
                                          ),
                                        ));
                                  },
                                ),
                              ),
                            ],
                          )),


                          executionsController.isGalleryLoading.value
                              ? CircularLoader()
                              : (executionsController.galleryModel.value.data ?? []).isEmpty
                              ? Center(
                            child: AppText(
                              text: 'No Data Found...',
                              fontWeight: FontWeight.w400,
                              fontSize: 17.dp,
                              textAlign: TextAlign.center,
                              letterSpacing: 0.5,
                            ),
                          )
                              :         Expanded(
                            child: MasonryGridView.builder(
                              gridDelegate:
                                  const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                              ),
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              itemCount: executionsController
                                      .galleryModel.value.data?.length ??
                                  0,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: executionsController.galleryModel
                                              .value.data?.length ==
                                          index + 1
                                      ? EdgeInsets.only(
                                          bottom: 20.dp,
                                        )
                                      : EdgeInsets.zero,
                                  child: squareNetworkCacheImgWidget(
                                    height: 200.dp,
                                    imageUrl: executionsController.galleryModel
                                            .value.data?[index].image ??
                                        '',
                                    // 'https://images.pexels.com/photos/771742/pexels-photo-771742.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
                                    radius: 8,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
        ),
      ),
    );
  }
}
