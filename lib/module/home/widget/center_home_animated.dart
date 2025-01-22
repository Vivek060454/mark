import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/module/bottom_navigation_bar/bottom_navigation_screen.dart';
import 'package:mark_app/utils/assets.dart';
import 'package:mark_app/widgets/icon_widget.dart';
import 'package:mark_app/widgets/ripple_effect_widget.dart';

import '../../../utils/app_colors.dart';
import '../../../widgets/app_text.dart';

class ScrollingContainerAnimation extends StatefulWidget {
  @override
  _ScrollingContainerAnimationState createState() =>
      _ScrollingContainerAnimationState();
}

class _ScrollingContainerAnimationState
    extends State<ScrollingContainerAnimation> {
  double _verticalPosition = 0.0;
  double _horizontalPosition = 0.0;
  int _currentIndex = 0;
  bool _showItem4 = false;
  bool _moveItem3Left = false;
  bool _hideItem3 = false; // New flag to hide item 3
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  void _startAnimation() {
    _timer = Timer.periodic(Duration(seconds: 2), (timer) {
      setState(() {
        if (_currentIndex < 2) {
          _verticalPosition -= 100; // Scroll items up
        } else if (_currentIndex == 2) {
          _moveItem3Left = true; // Start moving item 3 to the left
          Future.delayed(Duration(milliseconds: 600), () {
            setState(() {
              _showItem4 = true; // Show item 4 after item 3 scrolls left
            });
          });
        }

        if (_currentIndex == 3) {
          // Hide item 3 once it moves to the left and transition completes
          Future.delayed(Duration(milliseconds: 800), () {
            setState(() {
              _hideItem3 = true; // Hide item 3 after it completes movement
              _verticalPosition = 0;
              _horizontalPosition = 0;
              _currentIndex = 0;
              _showItem4 = false;
              _moveItem3Left = false;
            });
          });
        } else {
          _currentIndex++;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> items = [
      Container(
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.all(8),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.1,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // Center the content horizontally
            crossAxisAlignment: CrossAxisAlignment.center,
            // Center the content vertically
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 13),
                child: AppText(
                  text: 'Take action now ',
                  fontWeight: FontWeight.w400,
                  fontSize: 26.dp,
                  fontFamily: 'AmbridgeDemoRegular',
                  color: AppColors.white,
                ),
              ),
              IconWidget(
                image: IconsAsset.exclamation,
                padding: EdgeInsets.only(bottom: 4),
              ),
              MyRippleEffectWidget(
                onTap: () {
                  selectedTab.value = 3;
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 3),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 16),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(90)),
                  child: Center(
                    child: AppText(
                      text: 'Execution',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.dp,
                      color: AppColors.primaryColor1,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      Container(
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.all(8),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.1,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // Center the content horizontally
            crossAxisAlignment: CrossAxisAlignment.center,
            // Center the content vertically
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 13),
                child: AppText(
                  text: 'Be part of the journey ',
                  fontWeight: FontWeight.w400,
                  fontSize: 26.dp,
                  fontFamily: 'AmbridgeDemoRegular',
                  color: AppColors.white,
                ),
              ),
              IconWidget(
                image: IconsAsset.exclamation,
                padding: EdgeInsets.only(bottom: 4),
              ),
              MyRippleEffectWidget(
                onTap: () {
                  selectedTab.value = 2;
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 19, vertical: 3),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 16),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(90)),
                  child: Center(
                    child: AppText(
                      text: 'Join now',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.dp,
                      color: AppColors.primaryColor1,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      Container(
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.all(8),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.1,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // Center the content horizontally
            crossAxisAlignment: CrossAxisAlignment.center,
            // Center the content vertically
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 13),
                child: AppText(
                  text: 'Get Latest Updates ',
                  fontWeight: FontWeight.w400,
                  fontSize: 22.dp,
                  fontFamily: 'AmbridgeDemoRegular',
                  color: AppColors.white,
                ),
              ),
              IconWidget(
                image: IconsAsset.exclamation,
                padding: EdgeInsets.only(bottom: 4),
              ),
              MyRippleEffectWidget(
                onTap: () {
                  selectedTab.value = 4;
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 3),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(90)),
                  child: Center(
                    child: AppText(
                      text: 'Connect Now',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.dp,
                      color: AppColors.primaryColor1,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      _showItem4
          ? Container(
              height: MediaQuery.of(context).size.height * 0.1,
              alignment: Alignment.center,
              child: Container(
                margin: const EdgeInsets.all(8),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.1,
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // Center the content horizontally
                  crossAxisAlignment: CrossAxisAlignment.center,
                  // Center the content vertically
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 9),
                      child: AppText(
                        text: 'Market Activation Recruitment Week ',
                        fontWeight: FontWeight.w400,
                        fontSize: 20.dp,
                        fontFamily: 'AmbridgeDemoRegular',
                        color: AppColors.white,
                      ),
                    ),
                    Image.asset(
                      IconsAsset.activation1,
                      height: 26.dp,
                      width: 26.dp,
                    )
                    // IconWidget(image: IconsAsset.activation),
                  ],
                ),
              ),
            )
          : SizedBox(),
    ];
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.1,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: items.asMap().entries.map((entry) {
            int index = entry.key;
            return AnimatedPositioned(
              duration: Duration(milliseconds: 800),
              // Extended duration for smoothness
              curve: Curves.easeInOut,
              // Smooth transition curve
              top: (index < 3) ? _verticalPosition + (index * 100) : null,
              left: (index == 2 && _moveItem3Left)
                  ? -MediaQuery.of(context)
                      .size
                      .width // Move Item 3 out of screen to the left
                  : 0,
              right: (index == 2 && _moveItem3Left)
                  ? MediaQuery.of(context).size.width
                  : 0,
              // Off-screen after moving
              child: entry.value,
            );
          }).toList(),
        ),
      ),
    );
  }
}

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_sizer/flutter_sizer.dart';
//
// import '../../../utils/app_colors.dart';
// import '../../../widgets/app_text.dart';
//
// class ScrollingContainerAnimation extends StatefulWidget {
//   @override
//   _ScrollingContainerAnimationState createState() =>
//       _ScrollingContainerAnimationState();
// }
//
// class _ScrollingContainerAnimationState
//     extends State<ScrollingContainerAnimation> {
//   double _verticalPosition = 0.0;
//   double _horizontalPosition = 0.0;
//   int _currentIndex = 0;
//   bool _showItem4 = false;
//   Timer? _timer;
//
//   List<Widget> _buildItems(BuildContext context) {
//     return [
//       _buildItem(context, Colors.red, 'Take action now '),
//       _buildItem(context, Colors.green, 'Be part of the journey'),
//       _buildItem(context, Colors.blue, 'Get Latest Updates'),
//       _buildItem(context, Colors.orange, 'Market Activation Recruitment Week'),
//     ];
//   }
//
//   Widget _buildItem(BuildContext context, Color color, String text) {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       height:MediaQuery.of(context).size.height *0.1,
//       alignment: Alignment.center,
//       child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               // Center the content horizontally
//               crossAxisAlignment: CrossAxisAlignment.center,
//               // Center the content vertically
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 5),
//                   child: AppText(
//                     text: 'Take action now ',
//                     fontWeight: FontWeight.w400,
//                     fontSize: 22.dp,
//                     fontFamily: 'AmbridgeDemoRegular',
//                     color: AppColors.white,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 13, vertical: 11),
//                   margin: const EdgeInsets.symmetric(
//                       horizontal: 13, vertical: 16),
//                   decoration: BoxDecoration(
//                       color: AppColors.white,
//                       borderRadius: BorderRadius.circular(90)),
//                   child: Center(
//                     child: AppText(
//                       text: 'Execution',
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16.dp,
//                       color: AppColors.primaryColor1,
//                     ),
//                   ),
//                 )
//               ],
//             ),
//     );
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _startAnimation();
//   }
//
//   void _startAnimation() {
//     _timer = Timer.periodic(Duration(seconds: 2), (timer) {
//       setState(() {
//         if (_currentIndex < 2) {
//           _verticalPosition -= 100; // Scroll up
//         } else if (_currentIndex == 2) {
//           _horizontalPosition -= 200; // Move left
//           Future.delayed(Duration(milliseconds: 500), () {
//             setState(() {
//               _showItem4 = true; // Show item 4
//             });
//           });
//         }
//
//         if (_currentIndex == 3) {
//           Future.delayed(Duration(milliseconds: 500), () {
//             setState(() {
//               _verticalPosition = 0;
//               _horizontalPosition = 0;
//               _currentIndex = 0;
//               _showItem4 = false;
//             });
//           });
//         } else {
//           _currentIndex++;
//         }
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final items = _buildItems(context);
//
//     return  Center(
//       child: Container(
//         width: MediaQuery.of(context).size.width,
//         height:MediaQuery.of(context).size.height *0.1,
//         clipBehavior: Clip.hardEdge,
//         decoration: BoxDecoration(
//           // color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Stack(
//           children: items.asMap().entries.map((entry) {
//             int index = entry.key;
//             if (index == 3 && !_showItem4) {
//               return SizedBox(); // Hide item 4 initially
//             }
//             return AnimatedPositioned(
//               duration: Duration(milliseconds: 500),
//               top: (index < 3) ? _verticalPosition + (index * 100) : null,
//               left: (index == 2) ? _horizontalPosition : 0,
//               right: 0,
//               child: entry.value,
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
