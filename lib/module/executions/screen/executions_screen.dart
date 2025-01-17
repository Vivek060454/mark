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
import 'package:mark_app/widgets/tag_line_loader.dart';

import '../../../utils/assets.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/icon_widget.dart';
import '../../home/widget/home_summary_detail_widget.dart';

class ExecutionsScreen extends StatefulWidget {
  const ExecutionsScreen({super.key});

  @override
  State<ExecutionsScreen> createState() => _ExecutionsScreenState();
}

class _ExecutionsScreenState extends State<ExecutionsScreen> {
  final ExecutionsController executionsController = Get.find();
  final GlobalKey appBarKey = GlobalKey();
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    apiCall();
  }

  apiCall() async {
    await executionsController.getGalleryApi(loading: executionsController.isGalleryApiCalled.value == 0);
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

    RenderBox renderBox = appBarKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
            top: position.dy +50,
            right: 15,
            child: Container(
              height: MediaQuery.of(context).size.height *0.2,
              width:  MediaQuery.of(context).size.width * 0.4,
              child: Stack(
                children: [
                  Positioned(
                      top: 0,
                      right: 75,
                      child: IconWidget(image: IconsAsset.chat,height: 32.dp,width: 32.dp,)),
                  Positioned(
                      top: 50,
                      right: 50,
                      child: IconWidget(image: IconsAsset.notification,height: 32.dp,width: 32.dp,)),
                  Positioned(
                      top: 80,
                      right: 0,
                      child: IconWidget(image: IconsAsset.profile,height: 32.dp,width: 32.dp,))


                ],
              ),
            )
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
key: appBarKey,
        elevation: 0,
        actions: [
          IconWidget(
              padding: EdgeInsets.all(8),
              image: IconsAsset.favoriteIcon,
              height: 22.dp,
              width: 22.dp,
              onTap: _toggleMenu
          )
        ],
        backgroundColor: AppColors.white,
        leadingWidth:  MediaQuery.of(context).size.width * 0.15,

        title:   Container(
          height: 45.dp,
          child: TextField(

            controller: executionsController.serach,
            decoration: InputDecoration(
              hintText: "Search for “your city",
              fillColor: AppColors.lightShadeGreyColor,
              filled: true,
              prefixIcon: IconWidget(
              image:   IconsAsset.mic,
                padding: EdgeInsets.all(11),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(6.0),
                child:  IconWidget(
                image:   IconsAsset.search,
                padding: EdgeInsets.all(8),
                  backgroundColor: AppColors.primaryColor,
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
          )

        ),


      ),
      body: Obx(
        () => SafeArea(
          child: executionsController.isGalleryLoading.value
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
                  : Padding(
                      padding: EdgeInsets.only(
                        left: 16.0,
                        right: 16,
                        top: 8,
                        bottom: 70.dp,
                      ),
                      child: Column(
                        children: [

                          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              AppText(text: 'OUs',fontSize: 14.dp,fontWeight: FontWeight.w600,color: AppColors.black1TextColor,),
SizedBox(
  height: 8.dp,
),

                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: Container(
                                    height: 1.dp,
                                    color:AppColors.outlineColor // Line color
                                  ),
                                ),
                              ),


                            ],
                          ),
                          SizedBox(
                            height: 90.dp,
                            child: CustomListView<String>(
                              scrollDirection: Axis.horizontal,
padding: EdgeInsets.zero,
                              listOfData: ['1','2','3','4'], itemBuilder: (BuildContext , String , int index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16,top: 10,bottom: 10),
                                child: Column(
                                  children: [
                                    squareNetworkCacheImgWidget(imageUrl: 'imageUrl',height: 50.dp),
                                    SizedBox(height: 4.dp,),
                                    AppText(text: 'EUR',fontWeight: FontWeight.w600,fontSize: 12.dp,)
                                  ],
                                ),
                              );

                            },

                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              AppText(text: 'Popular hastags',fontSize: 14.dp,fontWeight: FontWeight.w600,color: AppColors.black1TextColor,),
                              SizedBox(
                                height: 8.dp,
                              ),

                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: Container(
                                      height: 1.dp,
                                      color:AppColors.outlineColor // Line color
                                  ),
                                ),
                              ),

                            ],
                          ),
                          SizedBox(
                            height: 55.dp,
                            child: CustomListView<String>(
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.zero,
                              listOfData: ['1','2','3','4'], itemBuilder: (BuildContext , String , int index) {
                              return Padding(
                                  padding: const EdgeInsets.only(right: 16,top: 10,bottom: 10),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryColor,
                                      borderRadius: BorderRadius.circular(15)
                                    ),
                                    child: Center(child: AppText(text: '#SingleServes',fontSize: 14.dp,fontWeight: FontWeight.w600,)),
                                  )
                              );

                            },

                            ),
                          ),
                          Expanded(
                            child: MasonryGridView.builder(
                              gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                              ),
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              itemCount: executionsController.galleryModel.value.data?.length ?? 0,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding:executionsController.galleryModel.value.data?.length  == index +1 ?  EdgeInsets.only(

                                    bottom: 20.dp,
                                  ):  EdgeInsets.zero,
                                  child: squareNetworkCacheImgWidget(
                                    height: 200.dp,
                                    imageUrl: executionsController.galleryModel.value.data?[index].image ?? '',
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
