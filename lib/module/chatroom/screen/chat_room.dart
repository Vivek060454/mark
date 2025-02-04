import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mark_app/module/home/widget/menu_option_widget.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/list_view.dart';
import 'package:mark_app/widgets/network_cache_image_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../utils/navigation/navigation.dart';
import '../service/chat_room_service.dart';

class ChatRoomScreen extends StatefulWidget {
  const ChatRoomScreen({super.key});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  // late PusherService pusherService;
  List<String> messages = []; // List to hold the chat messages

  // @override
  // void initState() {
  //   super.initState();
  //   pusherService = PusherService();
  //   pusherService.pusher.connect();
  //   // You can listen for new messages from Pusher
  //   pusherService.channel.bind('new-message', (event) {
  //     setState(() {
  //       messages.add(event?.data ??''); // Add the new message to the list
  //     });
  //   });
  // }
  //
  // @override
  // void dispose() {
  //   pusherService.disconnect(); // Disconnect when leaving the screen
  //   super.dispose();
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
          child: AppBar(
            backgroundColor: AppColors.white,
            elevation: 0,
            leading: const Align(
                alignment: Alignment.topLeft,
                child: IconWidget(image: IconsAsset.back,padding: EdgeInsets.symmetric(vertical: 11,horizontal: 8),)),
            actions: const [
              MenuOption()
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconWidget(image: IconsAsset.pin1,),
                  SizedBox(
                    width: 5.dp,
                  ),
                  AppText(text: AppString.pinnedChat,fontSize: 18.dp,fontWeight: FontWeight.w400,),
                ],
              ),
              SizedBox(
                height: 215.dp,
                child: CustomListView(
                    listOfData: const ['1', '2','3'],
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, group, index) {
                      return MyRippleEffectWidget(
                        onTap: (){
                          Get.toNamed(Routes.singleChatRoomScreen);
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 8,right: 16,bottom: 8),
                          padding: EdgeInsets.all(16),
                          // height: 220.dp,
                          width: 165.dp,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.outlineColor)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                  Row(
                                    children: [
                                      IconWidget(image: IconsAsset.group),
                                      SizedBox(
                                        width: 5.dp,
                                      ),
                                      AppText(text: '12',fontSize: 12.dp,fontWeight: FontWeight.w600,color: AppColors.black1TextColor,),
                                    ],
                                  ),
                              Center(child: squareNetworkCacheImgWidget(imageUrl: 'imageUrl',height: 90.dp)),
                              SizedBox(
                                height: 5.dp,
                              ),
                              AppText(text: 'Mark team',fontSize: 16.dp,fontWeight: FontWeight.w400,),
                              SizedBox(
                                height: 5.dp,
                              ),
                              AppText(text: 'ONE NETWORK, ONE WEEK, TRUE GLOBAL IMPACT.',fontSize: 10.dp,fontWeight: FontWeight.w600,color: AppColors.black1TextColor,),

                            ],
                          )
                          ,
                        ),
                      );
                    }),
              ),
              SizedBox(
                height: 10.dp,
              ),
              Row(
                children: [
                  IconWidget(image: IconsAsset.chat1),
                  SizedBox(
                    width: 8.dp,
                  ),
                  AppText(text: AppString.allChats,fontSize: 18.dp,fontWeight: FontWeight.w400,)
                ],
              ),
              SizedBox(
                height: 10.dp,
              ),

           CustomListView(listOfData: ['1','2','3','4','5','6','7','8'],
               padding: EdgeInsets.zero,
               itemBuilder: (context,chat,index){
             return    Padding(
               padding: const EdgeInsets.symmetric(vertical: 8),
               child: MyRippleEffectWidget(
                 onTap: (){
                   Get.toNamed(Routes.singleChatRoomScreen);

                 },
                 child: Table(
                   columnWidths: {
                     0:FlexColumnWidth(2),
                     1:FlexColumnWidth(8)
                   },
                   children: [
                     TableRow(
                         children: [
                           Align(
                               alignment:Alignment.topLeft,
                               child: roundNetworkCacheImgWidget(imageUrl: 'imageUrl',height: 45.dp,width: 45.dp)),
                           Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               AppText(text: 'Lorem ipsum d',fontWeight: FontWeight.w400,fontSize: 16.dp,),
                               AppText(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',maxLines:1,overflow:TextOverflow.ellipsis,fontWeight: FontWeight.w400,fontSize: 12.dp,),
                             ],
                           )
                         ]
                     )
                   ],
                 ),
               ),
             );
           })
            ],
          ),
        ),
      ),
    );
  }
}
