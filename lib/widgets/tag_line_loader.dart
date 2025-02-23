import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';

class CircularLoader extends StatelessWidget {
  const CircularLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final randomTexts = _getRandomText();
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                AppColors.primaryColor1,
                AppColors.secondaryColor,
                AppColors.dashboardColor,
                AppColors.connectColor,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: CircularProgressIndicator(
              strokeWidth: 6,
              valueColor: AlwaysStoppedAnimation(AppColors.executionColor),
            ),
          ),
          SizedBox(
            height: 8.dp,
          ),
          AppText(
            text: randomTexts[0],
            fontSize: 16.dp,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
            textAlign: TextAlign.center,
          ),
          // Subtitle Text
          AppText(
            text: randomTexts[1],
            fontSize: 14.dp,
            fontWeight: FontWeight.w400,
            color: AppColors.black,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  List<String> _getRandomText() {
    List<List<String>> lines = [
      // ["Founded in 1886", "Coca-Cola was created by Dr. John Pemberton in Atlanta, Georgia."],
      ["${AppString().worldMostPopularSoda}", "${AppString().soldInOverCountriesWorldwide}"],
      // ["Original Price", "Coca-Cola was first sold for just 5 cents per glass."],
      // ["First Bottled", "Coca-Cola was first bottled in 1894 in Vicksburg, Mississippi."],
      ["${AppString().cokeRed}", "${AppString().backToTheLateCentury}"],
      // ["Santa Claus Connection", "Coca-Cola ads popularized the modern image of Santa in red and white."],
      // ["70 Million Servings", "Over 1.9 billion servings of Coca-Cola are consumed daily."],
      // ["Secret Formula", "The recipe is kept in a vault at the World of Coca-Cola in Atlanta."],
      ["${AppString().dietCoke}", "${AppString().launchedCalorieSoftDrink}"],
      // ["Space Explorer", "Coca-Cola was the first soft drink consumed in space in 1985."],
    ];
    return lines[Random().nextInt(lines.length)];
  }
}
