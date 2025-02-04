import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mark_app/widgets/icon_widget.dart';

import '../../utils/app_colors.dart';
import '../../utils/assets.dart';
import '../../utils/strings_utils.dart';
import '../../widgets/app_text.dart';
import '../../widgets/image _view_widget.dart';
import '../home/widget/menu_option_widget.dart';

class ConnectHubDetail extends StatefulWidget {
  const ConnectHubDetail({super.key});

  @override
  State<ConnectHubDetail> createState() => _ConnectHubDetailState();
}

class _ConnectHubDetailState extends State<ConnectHubDetail> {
  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:PreferredSize(
        preferredSize: Size.fromHeight(60.dp),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBar(
            elevation: 0,
            actions: const [MenuOption()],
            backgroundColor: AppColors.white,
            title: AppText(text: 'Lorem ipsum ',fontSize: 19.dp,fontWeight: FontWeight.w600,fontFamily: AppString.tcccFontFamilyName,color: AppColors.blackTextColor,),
            leadingWidth: 30.dp,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                fit: BoxFit.scaleDown,
                IconsAsset.back,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 14 / 9,
                child: ImageView(
                  // height: 400.h,
                  size: size,
                  image: 'image' ?? '',
                ),
              ),
              SizedBox(
                height: 10.dp,
              ),
              Table(
                columnWidths: {
                  0:FlexColumnWidth(8),
                  1:FlexColumnWidth(2)
                },
                children: [
                  TableRow(
                    children: [
                      AppText(text: 'Lorem ipsum dolor sit amet, consectetur adipisc ',fontSize: 16.dp,fontWeight: FontWeight.w400,),
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          margin: EdgeInsets.only(top: 6),
                          decoration:  BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.outlineColor
                          ),
                          child: IconWidget(image: IconsAsset.share2,imageColor:AppColors.primaryColor1,padding: EdgeInsets.all(11),height: 16.dp,width: 16.dp,),
                        ),
                      )
                    ]
                  )
                ],
              ),
              AppText(text: '02/02/0225',fontWeight: FontWeight.w400,fontSize: 11.dp,color: AppColors.black1TextColor,),
              SizedBox(height: 10.dp,),
              AppText(text: '''Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. 
                consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation
                ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non
                proident, sunt in culpa qui officia deserunt mollit anim id est laborum.''',)
            ],
          ),
        ),
      ),
    );
  }
}
