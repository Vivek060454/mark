// import 'package:flutter/material.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:flutter_sizer/flutter_sizer.dart';
// import 'package:get/get.dart';
// import 'package:mark_app/module/authentication/controller/auth_controller.dart';
// import 'package:mark_app/module/profile/controller/profile_controller.dart';
// import 'package:mark_app/utils/app_colors.dart';
// import 'package:mark_app/utils/strings_utils.dart';
// import 'package:mark_app/widgets/app_text.dart';
// import 'package:mark_app/widgets/custom_button.dart';
// import 'package:mark_app/widgets/loading_widget.dart';
//
// class TermsScreen extends StatefulWidget {
//   final String data;
//
//   const TermsScreen({super.key, required this.data});
//
//   @override
//   State<TermsScreen> createState() => _TermsScreenState();
// }
//
// class _TermsScreenState extends State<TermsScreen> {
//   final ProfileController profileController = Get.find();
//   final AuthController authController = Get.find();
//
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Obx(
//         () => profileController.privacyLoading.value
//             ? SizedBox(
//                 height: MediaQuery.of(context).size.height * 0.7,
//                 child: loadingWidget(),
//               )
//             : SizedBox(
//                 height: MediaQuery.of(context).size.height * 0.7,
//                 child: Padding(
//                   padding: const EdgeInsets.all(6.0),
//                   child: Column(
//                     children: <Widget>[
//                       // Header Row
//                       Row(
//                         children: [
//                           const SizedBox(width: 14),
//                           CircleAvatar(
//                             backgroundColor: AppColors.redGradient1,
//                             radius: 3,
//                           ),
//                           const SizedBox(width: 10),
//                           AppText(
//                             text: widget.data == 'terms' ? AppString().endUserLicenseAgreementSemiColun : AppString().privacyPolicySemiColun,
//                             color: AppColors.redGradient1,
//                           ),
//                           const Spacer(),
//                           IconButton(
//                             onPressed: () {
//                               Get.back();
//                             },
//                             icon: Icon(
//                               Icons.close_rounded,
//                               color: AppColors.redGradient1,
//                             ),
//                           ),
//                         ],
//                       ),
//                       Expanded(
//                         child: SingleChildScrollView(
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Html(
//                               shrinkWrap: true,
//                               data: widget.data == 'terms'
//                                   ? profileController.privacyModel.value.termsAndConditions
//                                   : profileController.privacyModel.value.policyAndPrivacy,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       CustomButton(
//                         onTap: () {
//                           if (widget.data == 'terms') {
//                             authController.termsAgree.value = true;
//                           } else {
//                             authController.privacyAgree.value = true;
//                           }
//                           Get.back();
//                         },
//                         text: AppString().agreeAndProceed,
//                         height: 42.dp,
//                         width: 200.dp,
//                         color: AppColors.redGradient1,
//                         textColor: AppColors.white,
//                       ),
//                       const SizedBox(height: 10),
//                     ],
//                   ),
//                 ),
//               ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:flutter_html/flutter_html.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/loading_widget.dart';
import '../../profile/controller/profile_controller.dart';
import '../controller/auth_controller.dart';

class TermsScreen extends StatefulWidget {
  final String data;

  const TermsScreen({super.key, required this.data});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  final ProfileController profileController = Get.find();
  final AuthController authController = Get.find();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkIfScrollable();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _checkIfScrollable() {
    if (_scrollController.position.maxScrollExtent == 0) {
      // Content is not scrollable, so we're already at the bottom
      if (widget.data == 'terms') {
        profileController.isTermsAtBottom.value = true;
      } else {
        profileController.isPrivacyAtBottom.value = true;
      }
    }
  }

  void _onScroll() {
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      if (widget.data == 'terms') {
        profileController.isTermsAtBottom.value = true;
      } else {
        profileController.isPrivacyAtBottom.value = true;
      }
      print('Reached the bottom of the scroll view!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (scrollNotification) {
        if (scrollNotification is ScrollEndNotification) {
          _onScroll();
        }
        return true;
      },
      child: Column(
        children: [
          Expanded(
            child: Obx(
              () => profileController.privacyLoading.value
                  ? SizedBox(
                      height: MediaQuery.of(context).size.height * 0.7,
                      child: loadingWidget(),
                    )
                  : Column(
                      children: <Widget>[
                        // Header Row
                        Row(
                          children: [
                            const SizedBox(width: 14),
                            CircleAvatar(
                              backgroundColor: AppColors.redGradient1,
                              radius: 3,
                            ),
                            const SizedBox(width: 10),
                            AppText(
                              text: widget.data == 'terms'
                                  ? AppString().endUserLicenseAgreementSemiColun
                                  : AppString().privacyPolicySemiColun,
                              color: AppColors.redGradient1,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                Get.back();
                              },
                              icon: Icon(
                                Icons.close_rounded,
                                color: AppColors.redGradient1,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            controller: _scrollController,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Html(
                                shrinkWrap: true,
                                data:widget.data == 'terms'? AppString().termAndConditionHTMLDATA :AppString().privacyPolicyHTMLData,
                                // data: widget.data == 'terms'
                                //     ? profileController
                                //         .privacyModel.value.termsAndConditions
                                //     : profileController
                                //         .privacyModel.value.policyAndPrivacy,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 20),
          Obx(() => CustomButton(
                onTap: widget.data == 'terms'
                    ? profileController.isTermsAtBottom.value
                        ? () {
                            if (widget.data == 'terms') {
                              authController.termsAgree.value = true;
                            } else {
                              authController.privacyAgree.value = true;
                            }
                            Get.back();
                          }
                        : () {}
                    : profileController.isPrivacyAtBottom.value
                        ? () {
                            if (widget.data == 'terms') {
                              authController.termsAgree.value = true;
                            } else {
                              authController.privacyAgree.value = true;
                            }
                            Get.back();
                          }
                        : () {},
                text: AppString().agreeAndProceed,
                height: 42.dp,
                width: 200.dp,
                color: widget.data == 'terms'
                    ? profileController.isTermsAtBottom.value
                        ? AppColors.redGradient1
                        : AppColors.grey
                    : profileController.isPrivacyAtBottom.value
                        ? AppColors.redGradient1
                        : AppColors.grey,
                textColor: AppColors.white,
              )),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
