import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';

import '../../helper/shared_preference.dart';
import '../../helper/snackbar_helper.dart';
import '../../model/ou_dashboard_data_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../utils/navigation/navigation.dart';
import '../../widgets/icon_widget.dart';
import '../../widgets/list_view.dart';
import '../../widgets/ripple_effect_widget.dart';
import '../../widgets/tag_line_loader.dart';
import '../home/widget/home_summary_detail_widget.dart';
import '../home/widget/menu_option_widget.dart';
import 'controller/mit_dashboard_controller.dart';

class MitDashboardScreen extends StatefulWidget {
  const MitDashboardScreen({super.key});

  @override
  State<MitDashboardScreen> createState() => _MitDashboardScreenState();
}

class _MitDashboardScreenState extends State<MitDashboardScreen> {
  final MitDashboardController mitDashboardController = Get.find();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => apiCall());

    super.initState();
  }
  apiCall() async {

    await mitDashboardController.getOuApi();
  }
  @override
  Widget build(BuildContext context) {
    final double minHeight = MediaQuery.of(context).size.height * 0.38;
    final double maxHeight = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.dp),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppBar(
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
                  Get.toNamed(Routes.postGalleryScreen);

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
        body:

        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 22),
            child: Obx(() =>

            (mitDashboardController.ouDashboardModel.value.data ??
                [])
                .isEmpty
                ? const CircularLoader()
                : Expanded(
              child: Column(

                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(8)),
                        color: AppColors.boxShadeGreyColor
                      ),
                      child: Table(
                        children: [
                          TableRow(
                            children: [
                              AppText(text: 'OU'),
                              AppText(text: 'User'),
                              AppText(text: 'Excecution')
                            ]
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(bottom: 55),
                    child: CustomListView<OuDashboardList>(
                        scrollController: mitDashboardController
                            .currentHeight.value ==
                            MediaQuery.of(context)
                                .size
                                .height *
                                0.38
                            ? true
                            : false,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 2),

                        listOfData: mitDashboardController.ouDashboardModel
                            .value.data ??
                            [],
                        itemBuilder: (context, dashboard, index) {

                          return Column(
                            children: [
                              Table(

                                children: [
                                  TableRow(
                                      children: [
                                        AppText(text: dashboard.name??'',fontSize: 16.dp,fontWeight: FontWeight.w600,color: AppColors.grey,),
                                        AppText(text: '${dashboard.totalUsers??''}',fontSize: 16.dp,fontWeight: FontWeight.w400,color: AppColors.grey,),
                                        AppText(text:  '${dashboard.totalExecutions??''}',fontSize: 16.dp,fontWeight: FontWeight.w400,color: AppColors.grey,)
                                      ]
                                  )
                                ],
                              ),
                              Divider()
                            ],
                          );
                        }),
                  ),
                ],
              ),
            )),
          ),
        ),
    );
  }
}
