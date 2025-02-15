
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/model/connect_hub_type_model.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';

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

  final ConnectHubController connectHubController = Get.put(ConnectHubController());

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    connectHubController.isConnectOnceLoading.value=true;
    await connectHubController.geConnectHubTypeApi();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(MediaQuery.of(context).size.height*0.07),

        child: AppBar(
          key: appBarKey,
          elevation: 0,
          actions: const [MenuOption()],
          backgroundColor: AppColors.white,
          leadingWidth: MediaQuery.of(context).size.width * 0.5,
          leading: Padding(
            padding: const EdgeInsets.only(top: 16,left: 21),
            child: AppText(text:AppString().explore,fontSize: 22.dp,fontWeight: FontWeight.w600,fontFamily: AppString.tcccFontFamilyName,),
          )
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16,left: 16,right: 16),
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.01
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
                                        fontWeight:connectHubController.selectedIndexType.value == type.id? FontWeight.w500:FontWeight.w400,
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
            SizedBox(
                height: MediaQuery.of(context).size.height * 0.02
            ),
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
