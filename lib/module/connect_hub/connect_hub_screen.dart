import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/connect_hub_type_model.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import '../../helper/shared_preference.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/network_cache_image_widget.dart';
import '../../widgets/ripple_effect_widget.dart';
import '../home/widget/crate_post_widget.dart';
import '../home/widget/home_summary_detail_widget.dart';
import '../home/widget/menu_option_widget.dart';
import 'connecthub_list_widget.dart';
import 'controller/connect_hub_controller.dart';

class ConnectHubScreen extends StatefulWidget {
  const ConnectHubScreen({super.key});

  @override
  State<ConnectHubScreen> createState() => _ConnectHubScreenState();
}

class _ConnectHubScreenState extends State<ConnectHubScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey appBarKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  final ConnectHubController connectHubController = Get.put(ConnectHubController());

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await connectHubController.geConnectHubTypeApi();

  }

  void _showCreatePostBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return CreatePostBottomSheet();
      },
    );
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
          top: position.dy + 50,
          right: 15,
          child: const MenuOption(),
        );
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
        title: const Center(
          child: HomeScoreCardDetail(
            animatedContainer: true,
          ),
        ),
        leading: MyRippleEffectWidget(
          onTap: () {
            _showCreatePostBottomSheet(context);
          },
          child:  IconWidget(
            padding: EdgeInsets.all(8),
            image: IconsAsset.editCircle,
            height: 24.dp,
            width: 24.dp,
          ),
        ),
      ),
      body:Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              height: 8.dp,
            ),
           Obx(()=>
           connectHubController.isConnectHubTypeLoading.value
               ? SizedBox()
               : (connectHubController.connectHubTypeModel.value.data ?? []).isEmpty
               ? SizedBox()
               :

               Container(
                 padding: EdgeInsets.symmetric(horizontal: 8),
                 height: 50.dp,
                   decoration: BoxDecoration(border: Border.all(color: AppColors.outlineColor),
               borderRadius: BorderRadius.circular(90),

               ),
               child: CustomListView<ConnectTypeList>(
                   scrollDirection: Axis.horizontal,

                   listOfData: connectHubController.connectHubTypeModel.value.data ?? [], itemBuilder: (context,type,index){
                 return MyRippleEffectWidget(
                   onTap: ()async{



                     await connectHubController.geConnectHubApi(page: 1,type:  type.id );
                     connectHubController.selectedIndexType.value=type.id??0;

                   },
                   child: Obx(
                       ()=> Container(
                       margin:  EdgeInsets.symmetric(horizontal: 2,vertical: 2),
                         padding: EdgeInsets.symmetric(horizontal: 11,vertical: 4),
                         decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(48),
                           color:connectHubController.selectedIndexType.value==type.id?AppColors.primaryColor1: AppColors.white
                         ),
                         child: Center(child: AppText(text: type.title??'',fontSize: 14.dp,fontWeight: FontWeight.w500,
                         color: connectHubController.selectedIndexType.value==type.id?AppColors.white:AppColors.primaryColor1,
                         ))),
                   ),
                 );
               })
               )
           ),

            Expanded(child: ConnectHubListWidget(type: connectHubController.selectedIndexType.value,))
          ],
        ),
      )
    );
  }
}