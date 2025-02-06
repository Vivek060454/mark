import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/list_view.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../utils/strings_utils.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../home/widget/menu_option_widget.dart';

class SingleChatRoomScreen extends StatefulWidget {
  const SingleChatRoomScreen({super.key});

  @override
  State<SingleChatRoomScreen> createState() => _SingleChatRoomScreenState();
}

class _SingleChatRoomScreenState extends State<SingleChatRoomScreen> {
  bool isMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: AppBar(
            backgroundColor: AppColors.white,
            elevation: 0,
            leading: const Align(
              alignment: Alignment.topLeft,
              child: IconWidget(
                image: IconsAsset.back,
                padding:
                    EdgeInsets.symmetric(vertical: 11, horizontal: 8),
              ),
            ),
            title: Align(
              alignment: Alignment.topLeft,
              child: Row(
                children: [
                  Align(
                      alignment: Alignment.topLeft,
                      child: roundNetworkCacheImgWidget(
                        imageUrl: 'imageUrl',
                        height: 36.dp,
                        width: 36.dp,
                      )),
                  SizedBox(
                    height: 5.dp,
                  ),
                  AppText(
                    text: 'Lorem ipsum d',
                    fontWeight: FontWeight.w500,
                    fontSize: 10.dp,
                  )
                ],
              ),
            ),
            actions: [
              IconWidget(
                image: IconsAsset.pin1,
                height: 24.dp,
              ),
              SizedBox(
                width: 15.dp,
              ),
              IconWidget(
                image: IconsAsset.moreHorizontal,
                imageColor: AppColors.primaryColor1,
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: CustomListView(
                listOfData: ['1', '2'],
                reverse: true,
                itemBuilder: (context, chat, index) {
                  return Align(
                    alignment:
                        isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isMe ? AppColors.primaryColor1 : AppColors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                          bottomLeft: isMe ? Radius.circular(12) : Radius.zero,
                          bottomRight: isMe ? Radius.zero : Radius.circular(12),
                        ),
                      ),
                      child: Column(
                        children: [
                          AppText(
                            text: 'Great! ',
                            color: isMe ? AppColors.white : Colors.black87,
                            fontSize: 13.dp,
                            fontWeight: FontWeight.w400,
                          ),
                          AppText(
                            text: '10:12',
                            color: isMe ? AppColors.white : Colors.black87,
                            fontSize: 13.dp,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              // height: MediaQuery.of(context).size.height * 0.09,
              child: Column(
                children: [
                  Divider(
                    color: AppColors.outlineColor,
                    height: 20.dp,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Table(
                      columnWidths: const {
                        0: FlexColumnWidth(1.5),
                        1: FlexColumnWidth(7),
                        2: FlexColumnWidth(1.5)
                      },
                      children: [
                        TableRow(children: [
                          IconWidget(
                            padding: const EdgeInsets.all(8),
                            image: IconsAsset.plus,
                            height: 22.dp,
                            width: 22.dp,
                          ),
                          SizedBox(
                              height: 45.dp,
                              child: TextField(
                                // controller: serach,

                                decoration: InputDecoration(
                                  hintText: AppString().typeAMessage,

                                  // hintText: "Search for “your city",
                                  fillColor: AppColors.lightShadeGreyColor,
                                  filled: true,
                                  hintStyle: TextStyle(
                                    fontSize: 14.dp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: AppString.fontFamilyName,
                                  ),
                                  contentPadding:
                                      const EdgeInsets.only(top: 2, left: 8),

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
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: IconWidget(
                              padding: const EdgeInsets.all(8),
                              borderRadius: 90,
                              image: IconsAsset.share1,
                              height: 22.dp,
                              width: 22.dp,
                              backgroundColor: AppColors.primaryColor1,
                            ),
                          ),
                        ])
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
