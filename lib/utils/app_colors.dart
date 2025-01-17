import 'package:flutter/material.dart';

class AppColors {
  static Color primaryColor = const Color(0xFF9092FF);
  static Color red = const Color(0xFFEE0000);
  static Color green = const Color(0xFF17C653);
  static Color hintTextColor = const Color(0xFF626262);
  static const Color lightGreyText = Color.fromRGBO(114, 119, 123, 1);
  static Color bottomBarGreyColor = const Color(0xFFF3F2F3);
  static Color bottomBarBlackColor = const Color(0xFF2F2F2F);
  static Color dialogBorderGrey = const Color(0xFFD9D9D9);

  static const Color textColor = Color.fromRGBO(59, 34, 48, 1);

  /// actual colors add from below
  static Color white = const Color(0xFFFFFFFF);
  static Color black = const Color(0xFF000000);
  static Color successColour = const Color(0xFF439F6E);
  static Color lightSuccessColour = const Color(0xFF257663);
  static Color error = const Color(0xFFF93232);
  static Color blackTF = const Color(0xFF474747);
  static Color blackHeading = const Color(0xFF1A1C1E);
  static Color blackTabHeading = const Color(0xFF333333);
  static Color grey = const Color(0xFF707070);
  static Color redTermColor = const Color(0xFFF50000);
  static Color loginTF = const Color(0xFFF5F5F5);
  static Color disableText = const Color(0xFF9E9E9E);
  static Color disableButton = const Color(0xFFDDDDDD);
  static Color textFieldBorderColor = const Color(0xFFEBEBEB);
  static Color lightGrey = const Color(0xFFEDEDED);
  static Color redGradient1 = const Color(0xFFF40000);
  static Color orangeGradient2 = const Color(0xFFF54D00);
  static Color lightOrangeGradient3 = const Color(0xFFE6822E);
  static Color lightBlueGradient4 = const Color(0xFF6AC9CE);

  static Color transparent = Colors.transparent;

  /// border gradient
  static List<Color> borderGradient = <Color>[
    AppColors.redGradient1,
    AppColors.orangeGradient2,
    AppColors.lightOrangeGradient3,
    AppColors.lightBlueGradient4,
  ];
  static List<Color> textGlobalGradient = <Color>[
    AppColors.redGradient1,
    AppColors.orangeGradient2,
    AppColors.lightOrangeGradient3,
    AppColors.lightOrangeGradient3.withOpacity(0.7),
    AppColors.lightBlueGradient4,
  ];
}
