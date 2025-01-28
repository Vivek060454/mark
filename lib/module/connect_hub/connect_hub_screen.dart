
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/connect_hub_type_model.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';
import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../utils/navigation/navigation.dart';
import '../../widgets/icon_widget.dart';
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
  final ConnectHubController connectHubController = Get.put(ConnectHubController());

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await connectHubController.geConnectHubTypeApi();

  }







  @override
  Widget build(BuildContext context) {

    return Scaffold(
        backgroundColor: AppColors.white,

      appBar:PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            key: appBarKey,
            elevation: 0,
            actions: const [
              MenuOption()
            ],
            backgroundColor: AppColors.white,
            leadingWidth: MediaQuery.of(context).size.width * 0.15,
            title: const Center(
              child: HomeScoreCardDetail(
                animatedContainer: true,
              ),
            ),
            leading:    AppSharedPreference.getRoleId == 2?const SizedBox(): MyRippleEffectWidget(
              onTap: () {
                if(  AppSharedPreference.getRoleId==2){
                  AppSnackBar.showSnackBar(
                    title: 'Error',
                    backgroundColor: AppColors.red,
                    message: "You don't have an access",
                  );
                  return;
                }
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(16.0),
                          ),
                          title:const DialogPost()

                      );
                    });
                // Get.toNamed(Routes.postGalleryScreen);

                // _showCreatePostBottomSheet(context);
              },
              child:  IconWidget(
                padding: const EdgeInsets.all(4),
                image: IconsAsset.editCircle,
                height: 24.dp,
                width: 24.dp,
              ),
            ),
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
               ? const SizedBox()
               : (connectHubController.connectHubTypeModel.value.data ?? []).isEmpty
               ? const SizedBox()
               :

               Container(
                 padding: const EdgeInsets.symmetric(horizontal: 8),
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
                       margin:  const EdgeInsets.symmetric(horizontal: 2,vertical: 2),
                         padding: const EdgeInsets.symmetric(horizontal: 11,vertical: 4),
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