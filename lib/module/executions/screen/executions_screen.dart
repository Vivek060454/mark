import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/executions/controller/executions_controller.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/custom_appBar.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';

class ExecutionsScreen extends StatefulWidget {
  const ExecutionsScreen({super.key});

  @override
  State<ExecutionsScreen> createState() => _ExecutionsScreenState();
}

class _ExecutionsScreenState extends State<ExecutionsScreen> {
  final ExecutionsController executionsController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    apiCall();
  }

  apiCall() async {
    await executionsController.getGalleryApi(loading: executionsController.isGalleryApiCalled.value == 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Executions Screen",
      ),
      body: Obx(
        () => SafeArea(
          child: executionsController.isGalleryLoading.value
              ? loadingWidget()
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
                        left: 8.0,
                        right: 8,
                        top: 8,
                        bottom: 70.dp,
                      ),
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
        ),
      ),
    );
  }
}
