import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/authentication/controller/resgister_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';



class SelectRoleScreen extends StatelessWidget {
  const SelectRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RegisterControllerController controller = Get.find();

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Grey Container (Initially on Top)
            Obx(
              () => AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                top: controller.isGreyOnTop.value ? height * 0.4 : height * 0.1,
                child: GestureDetector(
                  onTap: () {
                    // Trigger animation only on grey container tap
                    controller.isGreyOnTop.value = !controller.isGreyOnTop.value;
                  },
                  child: _buildContainer(
                    height: height,
                    width: width,
                    mainColor: AppColors.grey.withOpacity(0.5),
                    isTopContainer: true,
                    isGreyOnTop: controller.isGreyOnTop.value,
                    headerText:
                        !controller.isGreyOnTop.value ? AppString().markParticipant : AppString().markRouteLeader,
                    padding: controller.isGreyOnTop.value
                        ? EdgeInsets.only(top: height * 0.11)
                        : EdgeInsets.only(bottom: height * 0.11),
                  ),
                ),
              ),
            ),

            // Red (or Yellow) Container (Initially on Bottom)
            Obx(
              () => AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                top: controller.isGreyOnTop.value ? height * 0.1 : height * 0.4,
                child: GestureDetector(
                  onTap: () {
                    // Print "Tapped" for colored container tap
                    print("Tapped");
                  },
                  child: _buildContainer(
                    height: height,
                    width: width,
                    mainColor: controller.isGreyOnTop.value ? AppColors.redGradient1 : AppColors.lightOrangeGradient3,
                    isTopContainer: false,
                    isGreyOnTop: controller.isGreyOnTop.value,
                    headerText:
                        !controller.isGreyOnTop.value ? AppString().markRouteLeader : AppString().markParticipant,
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildContainer({
  required double height,
  required double width,
  required Color mainColor,
  required bool isTopContainer,
  required bool isGreyOnTop,
  required String headerText,
  required EdgeInsets padding,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(30),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      height: height * 0.45,
      width: width,
      decoration: BoxDecoration(
        color: mainColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Center(
              child: Padding(
                padding: padding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        headerText,
                        key: ValueKey<String>(headerText),
                        style: TextStyle(
                          color: AppColors.white,
                          fontFamily: AppString.tcccFontFamilyName,
                          fontSize: 18.dp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppText(
                      text: AppString().weSeeThatYouAreUsingAuthorizedEmailPleaseFillTheFormBelowToProceedFurther,
                      color: AppColors.white,
                      fontSize: 14.dp,
                      fontWeight: FontWeight.w400,
                      textAlign: TextAlign.center,
                      height: 1.3,
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            bottom: 0,
            left: !isTopContainer ? (isGreyOnTop ? 0 : width * 0.75) : (isGreyOnTop ? width * 0.75 : 0),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: isTopContainer
                    ? AppColors.grey
                    : (!isGreyOnTop ? AppColors.redGradient1 : AppColors.lightOrangeGradient3),
                borderRadius: BorderRadius.only(
                  topLeft: isTopContainer
                      ? (isGreyOnTop ? const Radius.circular(300) : const Radius.circular(0))
                      : (isGreyOnTop ? const Radius.circular(0) : const Radius.circular(300)),
                  topRight: isTopContainer
                      ? (isGreyOnTop ? const Radius.circular(0) : const Radius.circular(300))
                      : (isGreyOnTop ? const Radius.circular(300) : const Radius.circular(0)),
                  bottomLeft: isTopContainer
                      ? (isGreyOnTop ? const Radius.circular(0) : const Radius.circular(300))
                      : (isGreyOnTop ? const Radius.circular(0) : const Radius.circular(0)),
                  bottomRight: isTopContainer
                      ? (isGreyOnTop ? const Radius.circular(0) : const Radius.circular(0))
                      : (isGreyOnTop ? const Radius.circular(0) : const Radius.circular(0)),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
